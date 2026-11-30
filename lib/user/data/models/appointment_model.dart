import 'package:cloud_firestore/cloud_firestore.dart';
import '../../domain/entities/appointment_entity.dart';


class AppointmentModel extends AppointmentEntity {

  const AppointmentModel({

    required super.appointmentId,

    required super.bookingId,

    required super.userId,

    required super.doctorId,

    required super.doctorName,

    required super.doctorImage,

    required super.specialization,

    required super.date,

    required super.time,

    required super.status,

    required super.paymentStatus,

    required super.refundStatus,

    required super.createdAt,

  });


  factory AppointmentModel.fromMap(
      Map<String, dynamic> map,
      String id,
      ) {

    return AppointmentModel(

      appointmentId: id,

      bookingId: map['bookingId'] ?? '',

      userId: map['userId'] ?? '',


      doctorId: map['doctorId'] ?? '',

      doctorName: map['doctorName'] ?? '',

      doctorImage: map['doctorImage'] ?? '',

      specialization: map['specialization'] ?? '',


      date: map['date'] ?? '',

      time: map['time'] ?? '',


status: map['status'] as String? ?? 'pending',
paymentStatus: map['paymentStatus'] as String? ??'unknown',
refundStatus: map['refundStatus'] as String? ?? 'unknown',


      createdAt:
      (map['createdAt'] as Timestamp).toDate(),

    );

  }


  Map<String, dynamic> toMap() {

    return {

      'bookingId': bookingId,

      'userId': userId,


      'doctorId': doctorId,

      'doctorName': doctorName,

      'doctorImage': doctorImage,

      'specialization': specialization,


      'date': date,

      'time': time,


      'status': status,

      'paymentStatus': paymentStatus,
      'refundStatus': refundStatus,


      'createdAt':
      Timestamp.fromDate(createdAt),

    };
 
  }

}