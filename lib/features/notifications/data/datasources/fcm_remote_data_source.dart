import 'dart:async';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter_firebase_scalable_app/features/notifications/domain/entities/notification_entity.dart';

abstract class FcmRemoteDataSource {
  Future<String?> getToken();
  Future<void> requestPermission();
  Stream<NotificationEntity> get onNotificationReceived;
}

class FcmRemoteDataSourceImpl implements FcmRemoteDataSource {
  final FirebaseMessaging _messaging;
  final _notificationController =
      StreamController<NotificationEntity>.broadcast();

  FcmRemoteDataSourceImpl(this._messaging) {
    _init();
  }

  void _init() {
    FirebaseMessaging.onMessage.listen((RemoteMessage message) {
      if (message.notification != null) {
        _notificationController.add(
          NotificationEntity(
            title: message.notification!.title ?? '',
            body: message.notification!.body ?? '',
            data: message.data,
          ),
        );
      }
    });

    FirebaseMessaging.onMessageOpenedApp.listen((RemoteMessage message) {
      if (message.notification != null) {
        _notificationController.add(
          NotificationEntity(
            title: message.notification!.title ?? '',
            body: message.notification!.body ?? '',
            data: message.data,
          ),
        );
      }
    });
  }

  @override
  Future<String?> getToken() => _messaging.getToken();

  @override
  Future<void> requestPermission() async {
    await _messaging.requestPermission(alert: true, badge: true, sound: true);
  }

  @override
  Stream<NotificationEntity> get onNotificationReceived =>
      _notificationController.stream;
}
