import 'package:equatable/equatable.dart';
import 'package:flutter_firebase_scalable_app/features/notifications/domain/entities/notification_entity.dart';

abstract class NotificationState extends Equatable {
  const NotificationState();

  @override
  List<Object?> get props => [];
}

class NotificationInitial extends NotificationState {}

class NotificationLoading extends NotificationState {}

class NotificationLoaded extends NotificationState {
  final String? token;
  const NotificationLoaded(this.token);

  @override
  List<Object?> get props => [token];
}

class NotificationReceived extends NotificationState {
  final NotificationEntity notification;
  const NotificationReceived(this.notification);

  @override
  List<Object?> get props => [notification];
}

class NotificationError extends NotificationState {
  final String message;
  const NotificationError(this.message);

  @override
  List<Object?> get props => [message];
}
