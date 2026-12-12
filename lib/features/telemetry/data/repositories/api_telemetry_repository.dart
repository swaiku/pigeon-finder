import 'dart:async';
import 'dart:convert';
import 'dart:io';

import 'package:flutter/foundation.dart';
import 'package:http/http.dart' as http;
import 'package:uuid/uuid.dart';

import '../../../detection/domain/entities/detection_result.dart';
import '../../domain/repositories/telemetry_repository.dart';

/// Contract version of the events (`schema_version`).
const eventSchemaVersion = '1.0.0';

/// The telemetry event of one analysis (`telemetry-event.schema.json`).
Map<String, Object?> telemetryEvent(
  DetectionResult r, {
  required String installId,
  required String appVersion,
  required String platform,
}) => {
  'schema_version': eventSchemaVersion,
  'event_id': const Uuid().v4(),
  'install_id': installId,
  'prediction_id': r.predictionId,
  'image_id': r.imageId,
  'occurred_at': (r.analysedAt ?? DateTime.now()).toUtc().toIso8601String(),
  'model_version': r.modelVersion,
  'app_version': appVersion,
  'platform': platform,
  'inference_time_ms': r.inferenceTime.inMicroseconds / 1000,
  'pigeon_count': r.count,
  'predictions': [
    for (final b in r.birds)
      {
        'object_id': b.objectId,
        // Normalized [left, top, right, bottom] of the upright photo.
        'bbox': [
          b.left / r.photoWidth,
          b.top / r.photoHeight,
          b.right / r.photoWidth,
          b.bottom / r.photoHeight,
        ],
        'predicted_class': b.species,
        'confidence': b.confidence,
        'abstained': b.abstained,
      },
  ],
  'image_stats': {'width_px': r.photoWidth, 'height_px': r.photoHeight},
};

/// One feedback event per bird (`feedback-event.schema.json`): `other` for
/// [notPigeons], the predicted class otherwise (the user agreed by
/// publishing).
List<Map<String, Object?>> feedbackEvents(
  DetectionResult r,
  Set<int> notPigeons, {
  required String installId,
  DateTime? at,
}) => [
  for (final (i, b) in r.birds.indexed)
    {
      'schema_version': eventSchemaVersion,
      'event_id': const Uuid().v4(),
      'install_id': installId,
      'prediction_id': r.predictionId,
      'object_id': b.objectId,
      'image_id': r.imageId,
      'occurred_at': (at ?? DateTime.now()).toUtc().toIso8601String(),
      'model_version': r.modelVersion,
      'predicted_class': b.species,
      'predicted_abstained': b.abstained,
      'corrected_class': notPigeons.contains(i) ? 'other' : b.species,
    },
];

/// Queues events in [directory] (`telemetry.json`, `feedback.json`) and
/// posts them to pigeon-api in batches with the shared app key.
class ApiTelemetryRepository implements TelemetryRepository {
  ApiTelemetryRepository({
    required this.apiUrl,
    required this.apiKey,
    required this.appVersion,
    required this.directory,
    this.platform = 'android',
    http.Client? client,
  }) : _client = client ?? http.Client();

  final String apiUrl;
  final String apiKey;
  final Future<String> Function() appVersion;
  final Future<Directory> Function() directory;
  final String platform;
  final http.Client _client;

  /// Events per request: the API takes 1 to 100 and at most 1 MiB.
  static const batchSize = 50;

  /// Oldest events are dropped beyond this, so a long offline time cannot
  /// fill the phone.
  static const maxQueued = 2000;

  /// One queue operation at a time: they read and rewrite the same files.
  Future<void> _lock = Future.value();

  bool get _enabled => apiUrl.isNotEmpty && apiKey.isNotEmpty;

  @override
  Future<void> recordInference(DetectionResult result) => _safely(() async {
    if (!_enabled || result.modelVersion.isEmpty) return;
    final event = telemetryEvent(
      result,
      installId: await _installId(),
      appVersion: await appVersion(),
      platform: platform,
    );
    await _enqueue('telemetry', [event]);
    await _send();
  });

  @override
  Future<void> recordFeedback(DetectionResult result, Set<int> notPigeons) =>
      _safely(() async {
        if (!_enabled || result.modelVersion.isEmpty || result.count == 0) {
          return;
        }
        final events = feedbackEvents(
          result,
          notPigeons,
          installId: await _installId(),
        );
        await _enqueue('feedback', events);
        await _send();
      });

  @override
  Future<void> flush() => _safely(_send);

  Future<void> _send() async {
    if (!_enabled) return;
    // Telemetry first: the API matches feedback to it, in either order.
    for (final kind in ['telemetry', 'feedback']) {
      while (await _sendBatch(kind)) {}
    }
  }

  /// Telemetry never breaks the app: a disk or network error is logged.
  Future<void> _safely(Future<void> Function() action) async {
    try {
      await action();
    } on Object catch (e) {
      debugPrint('Telemetry: $e');
    }
  }

  /// Sends the oldest batch of [kind]; whether another one may follow.
  Future<bool> _sendBatch(String kind) => _locked(() async {
    final queue = await _read(kind);
    if (queue.isEmpty) return false;
    final batch = queue.take(batchSize).toList();
    final http.Response response;
    try {
      response = await _client
          .post(
            Uri.parse('$apiUrl/$kind'),
            headers: {'Content-Type': 'application/json', 'X-API-Key': apiKey},
            body: jsonEncode({'events': batch}),
          )
          .timeout(const Duration(seconds: 20));
    } on Object catch (e) {
      // shortcut: retried at the next start or event, no backoff timer;
      // add one if events pile up offline.
      debugPrint('Telemetry: $kind not sent ($e)');
      return false;
    }
    final status = response.statusCode;
    if (status >= 500 || status == 401 || status == 429) {
      // Server down or wrong key: keep the batch for later.
      debugPrint('Telemetry: $kind kept, API answered $status');
      return false;
    }
    if (status != 200) {
      // The API rejects the whole batch and resending it unchanged cannot
      // succeed: drop it rather than block every event behind it.
      debugPrint('Telemetry: $kind batch dropped, $status ${response.body}');
    }
    if (status == 200) debugPrint('Telemetry: sent ${batch.length} $kind');
    await _write(kind, queue.skip(batch.length).toList());
    return true;
  });

  Future<void> _enqueue(String kind, List<Map<String, Object?>> events) =>
      _locked(() async {
        final queue = [...await _read(kind), ...events];
        await _write(
          kind,
          queue.length > maxQueued
              ? queue.sublist(queue.length - maxQueued)
              : queue,
        );
      });

  Future<T> _locked<T>(Future<T> Function() action) {
    final result = _lock.then((_) => action());
    _lock = result.then((_) {}, onError: (Object _) {});
    return result;
  }

  Future<List<Object?>> _read(String kind) async {
    final file = File('${(await directory()).path}/$kind.json');
    if (!await file.exists()) return [];
    try {
      return jsonDecode(await file.readAsString()) as List<Object?>;
    } on FormatException {
      return []; // a corrupt queue is lost, not fatal
    }
  }

  Future<void> _write(String kind, List<Object?> queue) async {
    final dir = (await directory()).path;
    final temporary = await File('$dir/.$kind.json')
        .writeAsString(jsonEncode(queue), flush: true);
    await temporary.rename('$dir/$kind.json');
  }

  String? _install;

  /// Random UUID of this installation, kept until the app is removed.
  Future<String> _installId() async {
    if (_install case final id?) return id;
    final file = File('${(await directory()).path}/install_id');
    if (!await file.exists()) {
      await file.writeAsString(const Uuid().v4(), flush: true);
    }
    return _install = (await file.readAsString()).trim();
  }
}
