
import 'package:equatable/equatable.dart';

class BookingEntity extends Equatable {

  final String bookingId;

  // User
  final String userId;


  // Doctor
  final String doctorId;
  final String doctorName;
  final String doctorImage;
  final String specialization;


  // Appointment details
  final String date;
  final String time;


  // Payment
  final double amount;


  // Booking status
  final String status;


  final DateTime createdAt;


  const BookingEntity({

    required this.bookingId,

    required this.userId,


    required this.doctorId,
    required this.doctorName,
    required this.doctorImage,
    required this.specialization,


    required this.date,
    required this.time,


    required this.amount,


    required this.status,


    required this.createdAt,

  });


  @override
  List<Object?> get props => [

    bookingId,

    userId,


    doctorId,
    doctorName,
    doctorImage,
    specialization,


    date,
    time,


    amount,


    status,


    createdAt,

  ];
}