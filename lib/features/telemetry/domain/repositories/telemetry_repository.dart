import '../../../detection/domain/entities/detection_result.dart';

/// Anonymous events for piaf (`piaf/contracts`): what the models saw on each
/// photo, and what the user said about it. Queued on the phone and sent in
/// batches; nothing here ever fails the caller.
abstract interface class TelemetryRepository {
  /// Queues the telemetry event of one completed analysis.
  Future<void> recordInference(DetectionResult result);

  /// Queues one feedback event per bird when the post is published: `other`
  /// for the birds at [notPigeons] (indices in `result.birds`), agreement
  /// with the prediction for the others.
  Future<void> recordFeedback(DetectionResult result, Set<int> notPigeons);

  /// Sends what is queued; what cannot be sent stays for the next time.
  Future<void> flush();
}
