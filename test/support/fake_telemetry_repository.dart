import 'package:pigeon_finder/features/detection/domain/entities/detection_result.dart';
import 'package:pigeon_finder/features/telemetry/domain/repositories/telemetry_repository.dart';

/// Records what the app would send.
class FakeTelemetryRepository implements TelemetryRepository {
  final inferences = <DetectionResult>[];
  final feedback = <(DetectionResult, Set<int>)>[];

  @override
  Future<void> recordInference(DetectionResult result) async =>
      inferences.add(result);

  @override
  Future<void> recordFeedback(
    DetectionResult result,
    Set<int> notPigeons,
  ) async => feedback.add((result, notPigeons));

  @override
  Future<void> flush() async {}
}
