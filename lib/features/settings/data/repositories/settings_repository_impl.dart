import 'package:dartz/dartz.dart';
import 'package:flutter_firebase_scalable_app/core/error/failures.dart';
import 'package:flutter_firebase_scalable_app/features/settings/data/datasources/settings_remote_data_source.dart';
import 'package:flutter_firebase_scalable_app/features/settings/domain/entities/user_profile_entity.dart';
import 'package:flutter_firebase_scalable_app/features/settings/domain/repositories/settings_repository.dart';

class SettingsRepositoryImpl implements SettingsRepository {
  final SettingsRemoteDataSource remoteDataSource;

  SettingsRepositoryImpl(this.remoteDataSource);

  @override
  Future<Either<Failure, UserProfileEntity>> getUserProfile(
    String userId,
  ) async {
    try {
      final profile = await remoteDataSource.getUserProfile(userId);
      return Right(profile);
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, void>> updateUserProfile(
    UserProfileEntity profile,
  ) async {
    try {
      final model = UserProfileModel(
        id: profile.id,
        email: profile.email,
        displayName: profile.displayName,
        bio: profile.bio,
        photoUrl: profile.photoUrl,
      );
      await remoteDataSource.updateUserProfile(model);
      return const Right(null);
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }
}
