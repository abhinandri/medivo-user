
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';

import 'package:user_app/user/core/utils/app_navigator.dart';
import 'package:user_app/user/domain/repositories/appointment_repository.dart';
import 'package:user_app/user/presentation/screens/appointment_details_screen.dart';

class NotificationService {
  static final FirebaseMessaging _messaging =
      FirebaseMessaging.instance;

  static AppointmentRepository? _appointmentRepository;

  static String? _pendingAppointmentId;

  static bool _initialized = false;

  static void configure({
    required AppointmentRepository appointmentRepository,
  }) {
    _appointmentRepository = appointmentRepository;
  }

  static Future<void> initialize() async {
    if (_initialized) return;
    _initialized = true;

    final settings = await _messaging.requestPermission(
      alert: true,
      badge: true,
      sound: true,
    );

    debugPrint(
      'Notification permission: ${settings.authorizationStatus}',
    );

    final token = await _messaging.getToken();

    if (token != null) {
      await saveToken(token);
    }

    _messaging.onTokenRefresh.listen(saveToken);

    // Foreground messages
    FirebaseMessaging.onMessage.listen((message) {
      debugPrint(
        'Foreground notification: ${message.notification?.title}',
      );
    });

    // App opened from background
    FirebaseMessaging.onMessageOpenedApp.listen((message) {
      final appointmentId = message.data['appointmentId'];

      if (appointmentId != null) {
        openAppointment(appointmentId);
      }
    });

    // App opened from terminated state
    final initialMessage = await _messaging.getInitialMessage();

    if (initialMessage != null) {
      final appointmentId =
          initialMessage.data['appointmentId'];

      if (appointmentId != null) {
        _pendingAppointmentId = appointmentId;
      }
    }
  }

  static Future<void> openPendingAppointment() async {
    final appointmentId = _pendingAppointmentId;

    if (appointmentId == null) return;

    _pendingAppointmentId = null;

    await openAppointment(appointmentId);
  }

  static Future<void> openAppointment(
    String appointmentId,
  ) async {
    try {
      final user = FirebaseAuth.instance.currentUser;

      if (user == null) {
        _pendingAppointmentId = appointmentId;
        return;
      }

      final repository = _appointmentRepository;

      if (repository == null) {
        debugPrint('Appointment repository not configured.');
        return;
      }

      final appointment =
          await repository.getAppointmentById(appointmentId);

      if (appointment.userId != user.uid) {
        debugPrint('Appointment does not belong to this patient.');
        return;
      }

      final navigator = navigatorKey.currentState;

      if (navigator == null) {
        _pendingAppointmentId = appointmentId;
        return;
      }

      navigator.push(
        MaterialPageRoute(
          builder: (_) => AppointmentDetailsScreen(
            appointment: appointment,
          ),
        ),
      );
    } catch (e) {
      debugPrint('Error opening appointment: $e');
    }
  }

  static Future<void> saveToken(String token) async {
    final user = FirebaseAuth.instance.currentUser;

    if (user == null) {
      debugPrint('No logged-in patient. Token not saved.');
      return;
    }

    try {
      await FirebaseFirestore.instance
          .collection('users')
          .doc(user.uid)
          .collection('fcmTokens')
          .doc(token)
          .set({
        'token': token,
        'platform': 'android',
        'updatedAt': FieldValue.serverTimestamp(),
      });

      debugPrint('Patient FCM token saved successfully.');
    } catch (e) {
      debugPrint('Error saving patient FCM token: $e');
    }
  }
}
