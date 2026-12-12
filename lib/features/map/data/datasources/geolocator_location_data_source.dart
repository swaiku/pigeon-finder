import 'package:flutter/foundation.dart';
import 'package:geolocator/geolocator.dart';
import 'package:latlong2/latlong.dart';

import '../../../../core/error/failures.dart';
import 'location_data_source.dart';

/// Device position through the `geolocator` plugin.
class const GeolocatorLocationDataSource() implements LocationDataSource {
  /// Minimum distance (in meters) before the stream emits again.
  static const _distanceFilter = 10;

  static const _settings = LocationSettings(
    accuracy: LocationAccuracy.high,
    distanceFilter: _distanceFilter,
  );

  /// Without a fix (emulator with no mocked location, indoor GPS) the platform
  /// never answers, so give up and let the caller fall back.
  static const _fixTimeout = Duration(seconds: 5);

  /// A known position older than this may be in another city.
  static const _lastKnownMaxAge = Duration(minutes: 10);

  @override
  Future<LatLng> getCurrentPosition() async {
    await _ensureAccess();
    return _fix(LocationAccuracy.high);
  }

  @override
  Future<LatLng> getApproximatePosition() async {
    await _ensureAccess();
    Position? last;
    try {
      last = await Geolocator.getLastKnownPosition();
    } on Exception catch (e) {
      debugPrint('No last known position: $e');
    }
    if (last != null &&
        DateTime.now().difference(last.timestamp) < _lastKnownMaxAge) {
      return LatLng(last.latitude, last.longitude);
    }
    // Wi-Fi and cell towers answer in about a second, the GPS can take 5 s.
    return _fix(LocationAccuracy.medium);
  }

  /// A new fix, once the access was checked.
  Future<LatLng> _fix(LocationAccuracy accuracy) async {
    try {
      final p = await Geolocator.getCurrentPosition(
        locationSettings: LocationSettings(
          accuracy: accuracy,
          timeLimit: _fixTimeout,
        ),
      );
      return LatLng(p.latitude, p.longitude);
    } on Exception catch (e) {
      throw LocationFailure('Could not read the position: $e');
    }
  }

  @override
  Future<bool> requestPermission() async {
    var permission = await Geolocator.checkPermission();
    if (permission == LocationPermission.denied) {
      permission = await Geolocator.requestPermission();
    }
    return permission != LocationPermission.denied &&
        permission != LocationPermission.deniedForever;
  }

  @override
  Stream<LatLng> watchPosition() async* {
    await _ensureAccess();
    yield* Geolocator.getPositionStream(locationSettings: _settings)
        .map((p) => LatLng(p.latitude, p.longitude));
  }

  Future<void> _ensureAccess() async {
    if (!await Geolocator.isLocationServiceEnabled()) {
      throw const LocationFailure('Location services are disabled');
    }
    var permission = await Geolocator.checkPermission();
    if (permission == LocationPermission.denied) {
      permission = await Geolocator.requestPermission();
    }
    if (permission == LocationPermission.denied ||
        permission == LocationPermission.deniedForever) {
      throw const PermissionFailure('Location permission denied');
    }
  }
}
