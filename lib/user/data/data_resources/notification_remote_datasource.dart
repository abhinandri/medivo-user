import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';

import '../models/notification_model.dart';

class NotificationRemoteDatasource {
  final FirebaseFirestore firestore;
  final FirebaseAuth auth;

  NotificationRemoteDatasource(this.firestore, this.auth);

  CollectionReference<Map<String, dynamic>> get _notifications {
    final user = auth.currentUser;

    if (user == null) {
      throw Exception('User not logged in');
    }

    return firestore
        .collection('users')
        .doc(user.uid)
        .collection('notifications');
  }

  // Get notification history
  Stream<List<NotificationModel>> getNotifications() {
    return _notifications
        .orderBy('createdAt', descending: true)
        .snapshots()
        .map((snapshot) {
      return snapshot.docs.map((doc) {
        return NotificationModel.fromMap(
          doc.data(),
          doc.id,
        );
      }).toList();
    });
  }

  // Mark one notification as read
  Future<void> markAsRead(String notificationId) async {
    await _notifications.doc(notificationId).update({
      'isRead': true,
    });
  }

  // Mark all notifications as read
  Future<void> markAllAsRead() async {
    final snapshot = await _notifications
        .where('isRead', isEqualTo: false)
        .get();

    final batch = firestore.batch();

    for (final doc in snapshot.docs) {
      batch.update(doc.reference, {'isRead': true});
    }

    await batch.commit();
  }
}