import 'dart:convert';
import 'dart:io';

import 'package:cloud_firestore/cloud_firestore.dart';
import '../../domain/entities/booking_entity.dart';
import '../../domain/repositories/booking_repository.dart';
import '../models/booking_model.dart';

class BookingRepositoryImpl implements BookingRepository {
  final FirebaseFirestore firestore;

  BookingRepositoryImpl(this.firestore);

  @override
  Future<String> createBookingWithSlotUpdate(BookingEntity booking) async {
    final doctorRef = firestore.collection('doctors').doc(booking.doctorId);

    final bookingRef = firestore.collection('bookings').doc();

    final appointmentRef = firestore.collection('appointments').doc();

    String bookingId = '';

    bookingId = bookingRef.id;
    await firestore.runTransaction((transaction) async {
      final doctorSnapshot = await transaction.get(doctorRef);

      if (!doctorSnapshot.exists) {
        throw Exception("Doctor not found");
      }

      final data = doctorSnapshot.data() as Map<String, dynamic>;

      final availability = Map<String, dynamic>.from(
        data['availability'] ?? {},
      );

      print("Firestore availability keys: ${availability.keys}");
print("Booking selected date: ${booking.date}");

      if (!availability.containsKey(booking.date)) {
        throw Exception("Selected date not available");
      }

      final slots = List<String>.from(availability[booking.date]);

      if (!slots.contains(booking.time)) {
        throw Exception("Selected time already booked");
      }

      // Remove selected slot
      slots.remove(booking.time);

      if (slots.isEmpty) {
        availability.remove(booking.date);
      } else {
        availability[booking.date] = slots;
      }

      // Update doctor availability
      transaction.update(doctorRef, {'availability': availability});

      // Create booking document
      final model = BookingModel(
        bookingId: bookingRef.id,
        doctorId: booking.doctorId,
        userId: booking.userId,
        doctorName: booking.doctorName,
        doctorImage: booking.doctorImage,
        specialization: booking.specialization,
        date: booking.date,
        time: booking.time,
        amount: booking.amount,
        status: booking.status,
        createdAt: booking.createdAt,
      );

      transaction.set(bookingRef, model.toMap());


      transaction.set(appointmentRef, {
        'bookingId': bookingRef.id,

        'userId': booking.userId,

        'doctorId': booking.doctorId,

        'doctorName': booking.doctorName,

        'doctorImage': booking.doctorImage,

        'specialization': booking.specialization,

        'date': booking.date,

        'time': booking.time,

        'status': 'pending',

        'consultationFee':booking.amount,

        'paymentStatus': 'paid',

        'createdAt': Timestamp.now(),
      });
    });



 final client = HttpClient();
print('📤 Sending doctor notification...');
print('Appointment ID: ${appointmentRef.id}');
print('Backend URL: http://192.168.1.3:3000/notify-doctor');
try {


  final uri = Uri.parse(
    'http://192.168.1.3:3000/notify-doctor',
  );

  final request = await client.postUrl(uri);

  request.headers.set(
    HttpHeaders.contentTypeHeader,
    'application/json',
  );

  request.write(jsonEncode({
    'appointmentId': appointmentRef.id,
  }));

  final response = await request.close();

  if (response.statusCode == 200) {
    print('Doctor notification sent successfully.');
  } else {
    print('Notification failed: ${response.statusCode}');
  }
} catch (e) {
  print('Notification error: $e');
} finally {
  client.close();
}
    return bookingRef.id;
  }
}
