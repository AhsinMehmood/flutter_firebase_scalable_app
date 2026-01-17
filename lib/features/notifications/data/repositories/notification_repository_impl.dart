import 'package:dartz/dartz.dart';
import 'package:flutter_firebase_scalable_app/core/error/failures.dart';
import 'package:flutter_firebase_scalable_app/features/notifications/data/datasources/fcm_remote_data_source.dart';
import 'package:flutter_firebase_scalable_app/features/notifications/domain/entities/notification_entity.dart';
import 'package:flutter_firebase_scalable_app/features/notifications/domain/repositories/notification_repository.dart';

class NotificationRepositoryImpl implements NotificationRepository {
  final FcmRemoteDataSource remoteDataSource;

  NotificationRepositoryImpl(this.remoteDataSource);

  @override
  Future<Either<Failure, String?>> getToken() async {
    try {
      final token = await remoteDataSource.getToken();
      return Right(token);
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, void>> requestPermission() async {
    try {
      await remoteDataSource.requestPermission();
      return const Right(null);
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }

  @override
  Stream<NotificationEntity> get onNotificationReceived =>
      remoteDataSource.onNotificationReceived;
}
