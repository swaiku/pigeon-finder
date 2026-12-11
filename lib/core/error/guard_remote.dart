import 'dart:async';
import 'dart:io';

import 'package:http/http.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

import 'failures.dart';

/// Runs a Supabase call, turning its errors into [Failure]s: only a lost
/// connection is a [NetworkFailure], any other error a [ServerFailure], so a
/// parsing bug never reads as "offline". Failures thrown by [call] pass as is.
Future<T> guardRemote<T>(Future<T> Function() call) async {
  try {
    return await call();
  } on Failure {
    rethrow;
  } on SocketException catch (e) {
    throw NetworkFailure(e.message);
  } on TimeoutException catch (e) {
    throw NetworkFailure('Timed out: ${e.message}');
  } on ClientException catch (e) {
    // Offline errors reach us wrapped in the http client's exception.
    throw NetworkFailure(e.message);
  } on PostgrestException catch (e) {
    throw ServerFailure(e.message);
  } on StorageException catch (e) {
    throw ServerFailure(e.message);
  } on FunctionException catch (e) {
    throw ServerFailure('Function answered ${e.status}: ${e.details}');
  } on AuthException catch (e) {
    throw AuthFailure(e.message);
  } on Exception catch (e) {
    throw ServerFailure(e.toString());
  }
}
