import 'package:dartz/dartz.dart';
import 'package:flutter_firebase_scalable_app/core/error/failures.dart';
import 'package:flutter_firebase_scalable_app/features/notifications/domain/entities/notification_entity.dart';

abstract class NotificationRepository {
  Future<Either<Failure, String?>> getToken();
  Future<Either<Failure, void>> requestPermission();
  Stream<NotificationEntity> get onNotificationReceived;
}
