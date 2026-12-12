import 'package:flutter_test/flutter_test.dart';
import 'package:latlong2/latlong.dart';
import 'package:pigeon_finder/features/map/domain/entities/map_post.dart';

void main() {
  test('a post expires 24 h after its creation', () {
    final post = MapPost(
      id: '3f2b8c1e-5a4d-4e6f-9b7a-0c1d2e3f4a51',
      user: 'grisou',
      place: 'Bastille',
      photoUrl: 'https://example.com/pigeon.jpg',
      position: const LatLng(48.8532, 2.3692),
      createdAt: DateTime.utc(2026, 10, 13, 10),
      count: 1,
      points: 10,
      coos: 1,
    );
    final now = DateTime.utc(2026, 10, 13, 22);
    expect(post.timeLeft(now: now), const Duration(hours: 12));
    expect(post.remaining(now: now), 0.5);
    expect(
      post.timeLeft(now: post.expiresAt.add(const Duration(minutes: 1))),
      Duration.zero,
    );
    expect(MapPost.lifetime, const Duration(hours: 24));
  });
}
