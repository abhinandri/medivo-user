import 'package:equatable/equatable.dart';

class AppointmentEntity extends Equatable {

  final String appointmentId;

  // Relation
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


  // Status
  final String status;

  final String paymentStatus;
  final String refundStatus;


  final DateTime createdAt;


  const AppointmentEntity({

    required this.appointmentId,

    required this.bookingId,

    required this.userId,

    required this.doctorId,
    required this.doctorName,
    required this.doctorImage,
    required this.specialization,

    required this.date,
    required this.time,

    required this.status,
    required this.paymentStatus,
    required this.refundStatus,

    required this.createdAt,

  });


  @override
  List<Object?> get props => [

    appointmentId,

    bookingId,

    userId,

    doctorId,
    doctorName,
    doctorImage,
    specialization,

    date,
    time,

    status,
    paymentStatus,
    refundStatus,

    createdAt,

  ];
}