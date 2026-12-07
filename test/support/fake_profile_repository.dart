import 'dart:io';

import 'package:pigeon_finder/core/error/failures.dart';
import 'package:pigeon_finder/features/profile/domain/entities/profile.dart';
import 'package:pigeon_finder/features/profile/domain/repositories/profile_repository.dart';

class FakeProfileRepository implements ProfileRepository {
  Profile profile = const Profile(username: 'grisou');
  Failure? failure;
  final uploaded = <String>[];

  @override
  Future<Profile> getProfile() async {
    if (failure case final f?) throw f;
    return profile;
  }

  @override
  Future<String> setAvatar(File photo) async {
    if (failure case final f?) throw f;
    uploaded.add(photo.path);
    return 'https://signed/avatar';
  }
}
