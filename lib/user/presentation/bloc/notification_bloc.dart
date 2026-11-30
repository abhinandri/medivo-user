import 'dart:async';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:user_app/user/domain/entities/notification_entity.dart';
import 'package:user_app/user/domain/repositories/notification_repository.dart';

import 'notification_event.dart';
import 'notification_state.dart';

class NotificationBloc extends Bloc<NotificationEvent, NotificationState> {
  final NotificationRepository repository;

  StreamSubscription<List<NotificationEntity>>? _notificationSubscription;

  NotificationBloc(this.repository) : super(const NotificationInitial()) {
    on<LoadNotifications>(_onLoadNotifications);
    on<MarkNotificationAsRead>(_onMarkAsRead);
    on<MarkAllNotificationsAsRead>(_onMarkAllAsRead);
    on<_NotificationsUpdated>(_onNotificationsUpdated);
 on<_NotificationStreamFailed>((event, emit) {
    emit(NotificationError(event.message));
  });
  }

  // Load notification history
  Future<void> _onLoadNotifications(
    LoadNotifications event,
    Emitter<NotificationState> emit,
  ) async {
    emit(const NotificationLoading());

    await _notificationSubscription?.cancel();

    _notificationSubscription = repository.getNotifications().listen(
      (notifications) {
        add(_NotificationsUpdated(notifications));
      },
      onError: (error) {
        add(_NotificationStreamFailed(error.toString()));
      },
    );
  }

  // Receive real-time notification updates
  void _onNotificationsUpdated(
    _NotificationsUpdated event,
    Emitter<NotificationState> emit,
  ) {
    emit(NotificationLoaded(event.notifications));
  }

  // Mark one notification as read
  Future<void> _onMarkAsRead(
    MarkNotificationAsRead event,
    Emitter<NotificationState> emit,
  ) async {
    try {
      await repository.markAsRead(event.notificationId);
    } catch (error) {
      emit(NotificationError(error.toString()));
    }
  }

  // Mark all notifications as read
  Future<void> _onMarkAllAsRead(
    MarkAllNotificationsAsRead event,
    Emitter<NotificationState> emit,
  ) async {
    try {
      await repository.markAllAsRead();
    } catch (error) {
      emit(NotificationError(error.toString()));
    }
  }

  @override
  Future<void> close() async {
    await _notificationSubscription?.cancel();
    return super.close();
  }
}

// Internal events for stream updates
class _NotificationsUpdated extends NotificationEvent {
  final List<NotificationEntity> notifications;

  const _NotificationsUpdated(this.notifications);

  @override
  List<Object?> get props => [notifications];
}

class _NotificationStreamFailed extends NotificationEvent {
  final String message;

  const _NotificationStreamFailed(this.message);

  @override
  List<Object?> get props => [message];
}