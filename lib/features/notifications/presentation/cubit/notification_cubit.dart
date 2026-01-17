import 'dart:async';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_firebase_scalable_app/features/notifications/domain/repositories/notification_repository.dart';
import 'package:flutter_firebase_scalable_app/features/notifications/presentation/cubit/notification_state.dart';

class NotificationCubit extends Cubit<NotificationState> {
  final NotificationRepository _repository;
  StreamSubscription? _notificationSubscription;

  NotificationCubit(this._repository) : super(NotificationInitial());

  Future<void> init() async {
    emit(NotificationLoading());

    // Request permission
    final permissionResult = await _repository.requestPermission();
    permissionResult.fold(
      (failure) => emit(NotificationError(failure.message)),
      (_) => null,
    );

    // Get token
    final tokenResult = await _repository.getToken();
    tokenResult.fold(
      (failure) => emit(NotificationError(failure.message)),
      (token) => emit(NotificationLoaded(token)),
    );

    // Listen to notifications
    await _notificationSubscription?.cancel();
    _notificationSubscription = _repository.onNotificationReceived.listen((
      notification,
    ) {
      emit(NotificationReceived(notification));
    });
  }

  @override
  Future<void> close() {
    _notificationSubscription?.cancel();
    return super.close();
  }
}
