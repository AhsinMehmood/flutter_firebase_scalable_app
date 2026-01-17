import 'package:dartz/dartz.dart';
import 'package:flutter_firebase_scalable_app/core/error/failures.dart';
import 'package:flutter_firebase_scalable_app/features/settings/domain/entities/user_profile_entity.dart';

abstract class SettingsRepository {
  Future<Either<Failure, UserProfileEntity>> getUserProfile(String userId);
  Future<Either<Failure, void>> updateUserProfile(UserProfileEntity profile);
}
