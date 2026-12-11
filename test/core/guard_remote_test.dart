import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart';
import 'package:pigeon_finder/core/error/failures.dart';
import 'package:pigeon_finder/core/error/guard_remote.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

void main() {
  Future<Failure> failureOf(Exception e) async {
    try {
      await guardRemote<void>(() async => throw e);
    } on Failure catch (f) {
      return f;
    }
    fail('No failure for $e');
  }

  test('only a lost connection reads as offline', () async {
    expect(
      await failureOf(ClientException('Failed host lookup')),
      isA<NetworkFailure>(),
    );
    expect(
      await failureOf(const FormatException('bad date')),
      isA<ServerFailure>(),
    );
    expect(
      await failureOf(const PostgrestException(message: 'denied')),
      isA<ServerFailure>(),
    );
  });

  test('a failure thrown by the call passes as is', () async {
    const failure = PhotoTooLargeFailure('big');
    expect(await failureOf(failure), failure);
  });
}
