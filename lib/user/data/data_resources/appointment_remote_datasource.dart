import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';

import '../models/appointment_model.dart';


class AppointmentRemoteDatasource {

  final FirebaseFirestore firestore;
  final FirebaseAuth auth;


  AppointmentRemoteDatasource(
    this.firestore,
    this.auth,
  );


  Future<List<AppointmentModel>> getUserAppointments() async {

    final userId = auth.currentUser?.uid;


    if (userId == null) {
      throw Exception("User not logged in");
    }


    final snapshot = await firestore
        .collection('appointments')
        .where(
          'userId',
          isEqualTo: userId,
        )
        .orderBy(
          'createdAt',
          descending: true,
        )
        .get();



    return snapshot.docs.map((doc) {

      return AppointmentModel.fromMap(
        doc.data(),
        doc.id,
      );

    }).toList();


  }

  Future<AppointmentModel> getAppointmentById(
  String appointmentId,
) async {
  final userId = auth.currentUser?.uid;

  if (userId == null) {
    throw Exception('User not logged in');
  }

  final doc = await firestore
      .collection('appointments')
      .doc(appointmentId)
      .get();

  if (!doc.exists) {
    throw Exception('Appointment not found');
  }

  final data = doc.data()!;

  // Ensure the appointment belongs to the logged-in patient.
  if (data['userId'] != userId) {
    throw Exception('You cannot access this appointment');
  }

  return AppointmentModel.fromMap(data, doc.id);
}


Future<void> cancelAppointment(String appointmentId) async {
  final userId = auth.currentUser?.uid;

  if (userId == null) {
    throw Exception('User not logged in');
  }

  final appointmentRef =
      firestore.collection('appointments').doc(appointmentId);

  await firestore.runTransaction((transaction) async {
    final snapshot = await transaction.get(appointmentRef);

    if (!snapshot.exists) {
      throw Exception('Appointment not found');
    }

    final data = snapshot.data()!;

    // Ensure the appointment belongs to the logged-in patient.
    if (data['userId'] != userId) {
      throw Exception('You cannot cancel this appointment');
    }

    final currentStatus = data['status'] as String? ?? '';

    if (['cancelled', 'rejected', 'completed']
        .contains(currentStatus.toLowerCase())) {
      throw Exception('This appointment cannot be cancelled');
    }

    final paymentStatus =
        (data['paymentStatus'] as String? ?? 'unknown')
            .toLowerCase();

    final updates = <String, dynamic>{
      'status': 'cancelled',
    };

    if (paymentStatus == 'paid') {
      updates['refundStatus'] = 'pending';
    } else {
      updates['refundStatus'] = 'not_required';
    }

    transaction.update(appointmentRef, updates);
  });
}


Future<void> rescheduleAppointment({
  required String appointmentId,
  required String date,
  required String time,
}) async {
  final userId = auth.currentUser?.uid;

  if (userId == null) {
    throw Exception('User not logged in');
  }

  final appointmentRef =
      firestore.collection('appointments').doc(appointmentId);

  await firestore.runTransaction((transaction) async {
    final snapshot = await transaction.get(appointmentRef);

    if (!snapshot.exists) {
      throw Exception('Appointment not found');
    }

    final data = snapshot.data()!;

    if (data['userId'] != userId) {
      throw Exception('You cannot reschedule this appointment');
    }

    final status =
        (data['status'] as String? ?? '').toLowerCase();

    if (['cancelled', 'rejected', 'completed'].contains(status)) {
      throw Exception('This appointment cannot be rescheduled');
    }

    transaction.update(appointmentRef, {
      'date': date,
      'time': time,
    });
  });
}




}