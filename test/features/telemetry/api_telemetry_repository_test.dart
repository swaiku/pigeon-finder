import 'dart:convert';
import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';
import 'package:pigeon_finder/features/detection/domain/entities/detection_result.dart';
import 'package:pigeon_finder/features/telemetry/data/repositories/api_telemetry_repository.dart';

const api = 'https://piaf.test/api';

DetectedBird bird(String species, {bool abstained = false, String id = ''}) =>
    DetectedBird(
      left: 100,
      top: 50,
      right: 300,
      bottom: 250,
      score: 0.9,
      species: species,
      confidence: abstained ? 0.5 : 0.95,
      abstained: abstained,
      objectId: id,
    );

final result = DetectionResult(
  photoWidth: 1000,
  photoHeight: 500,
  birds: [
    bird('feral pigeon', id: 'o1'),
    bird('other', abstained: true, id: 'o2'),
  ],
  inferenceTime: const Duration(microseconds: 425600),
  modelVersion: '0.1.0',
  predictionId: 'p1',
  imageId: 'i1',
  analysedAt: DateTime.utc(2026, 12, 7, 9, 30),
);

void main() {
  test('the telemetry event follows the contract', () {
    final e = telemetryEvent(
      result,
      installId: 'inst',
      appVersion: '0.6.0',
      platform: 'android',
    );
    // Required keys of telemetry-event.schema.json, nothing else.
    expect(e.keys.toSet(), {
      'schema_version',
      'event_id',
      'install_id',
      'prediction_id',
      'image_id',
      'occurred_at',
      'model_version',
      'app_version',
      'platform',
      'inference_time_ms',
      'pigeon_count',
      'predictions',
      'image_stats',
    });
    expect(e['occurred_at'], '2026-12-07T09:30:00.000Z');
    expect(e['inference_time_ms'], 425.6);
    expect(e['pigeon_count'], 2);
    final first = (e['predictions']! as List<Object?>).first! as Map;
    expect(first['object_id'], 'o1');
    expect(first['bbox'], [0.1, 0.1, 0.3, 0.5]);
    expect(first['predicted_class'], 'feral pigeon');
  });

  test('publishing agrees, a mark says other', () {
    final events = feedbackEvents(result, {0}, installId: 'inst');
    expect(events.map((e) => e['object_id']), ['o1', 'o2']);
    expect(events[0]['predicted_class'], 'feral pigeon');
    expect(events[0]['corrected_class'], 'other');
    expect(events[1]['predicted_abstained'], true);
    expect(events[1]['corrected_class'], 'other'); // agreement: it was other
    expect(events.map((e) => e['prediction_id']).toSet(), {'p1'});
  });

  group('queue', () {
    late Directory dir;
    late List<(String, int)> posted;
    late int status;

    setUp(() {
      dir = Directory.systemTemp.createTempSync('telemetry');
      posted = [];
      status = 200;
    });
    tearDown(() => dir.deleteSync(recursive: true));

    ApiTelemetryRepository repo({bool offline = false}) =>
        ApiTelemetryRepository(
          apiUrl: api,
          apiKey: 'key',
          appVersion: () async => '0.6.0',
          directory: () async => dir,
          client: MockClient((request) async {
            if (offline) throw const SocketException('offline');
            expect(request.headers['X-API-Key'], 'key');
            final events =
                (jsonDecode(request.body) as Map<String, dynamic>)['events']
                    as List<dynamic>;
            posted.add((request.url.path.split('/').last, events.length));
            return http.Response('{}', status);
          }),
        );

    List<dynamic> queued(String kind) {
      final file = File('${dir.path}/$kind.json');
      return file.existsSync()
          ? jsonDecode(file.readAsStringSync()) as List<dynamic>
          : [];
    }

    test('sends telemetry then feedback, and empties the queue', () async {
      final r = repo();
      await r.recordInference(result);
      await r.recordFeedback(result, {});
      expect(posted, [('telemetry', 1), ('feedback', 2)]);
      expect(queued('telemetry'), isEmpty);
      expect(queued('feedback'), isEmpty);
    });

    test('keeps the events offline and sends them later', () async {
      await repo(offline: true).recordInference(result);
      expect(queued('telemetry'), hasLength(1));
      await repo().flush();
      expect(posted, [('telemetry', 1)]);
      expect(queued('telemetry'), isEmpty);
    });

    test('keeps the batch when the server fails or the key is wrong', () async {
      for (final code in [503, 401]) {
        status = code;
        await repo().recordInference(result);
      }
      expect(queued('telemetry'), hasLength(2));
    });

    test('drops a batch the API refuses as invalid', () async {
      status = 422;
      await repo().recordInference(result);
      expect(queued('telemetry'), isEmpty);
    });

    test('keeps one installation id', () async {
      final r = repo();
      await r.recordInference(result);
      await repo().recordInference(result);
      final ids = File('${dir.path}/install_id').readAsStringSync();
      expect(ids, hasLength(36));
    });

    test('sends nothing without the API key', () async {
      await ApiTelemetryRepository(
        apiUrl: api,
        apiKey: '',
        appVersion: () async => '0.6.0',
        directory: () async => dir,
        client: MockClient((_) async => fail('no request expected')),
      ).recordInference(result);
      expect(queued('telemetry'), isEmpty);
    });
  });
}
