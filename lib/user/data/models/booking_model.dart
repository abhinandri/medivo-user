
import 'package:cloud_firestore/cloud_firestore.dart';
import '../../domain/entities/booking_entity.dart';

class BookingModel extends BookingEntity {

  const BookingModel({

    required super.bookingId,

    required super.userId,

    required super.doctorId,

    required super.doctorName,

    required super.doctorImage,

    required super.specialization,

    required super.date,

    required super.time,

    required super.amount,

    required super.status,

    required super.createdAt,

  });


  factory BookingModel.fromMap(
      Map<String, dynamic> map,
      String id,
      ) {

    return BookingModel(

      bookingId: id,

      userId: map['userId'] ?? '',

      doctorId: map['doctorId'] ?? '',

      doctorName: map['doctorName'] ?? '',

      doctorImage: map['doctorImage'] ?? '',

      specialization: map['specialization'] ?? '',


      date: map['date'] ?? '',

      time: map['time'] ?? '',


      amount: (map['amount'] ?? 0).toDouble(),


      status: map['status'] ?? 'pending',


      createdAt:
      (map['createdAt'] as Timestamp).toDate(),

    );
  }


  Map<String, dynamic> toMap() {

    return {

      'userId': userId,

      'doctorId': doctorId,

      'doctorName': doctorName,

      'doctorImage': doctorImage,

      'specialization': specialization,


      'date': date,

      'time': time,


      'amount': amount,


      'status': status,


      'createdAt':
      Timestamp.fromDate(createdAt),

    };

  }

}