import 'package:equatable/equatable.dart';

abstract class BookingEvent extends Equatable {
  const BookingEvent();

  @override
  List<Object?> get props => [];
}

class SelectDateEvent extends BookingEvent {
  final String date;

  const SelectDateEvent(this.date);

  @override
  List<Object?> get props => [date];
}

class SelectTimeEvent extends BookingEvent {
  final String time;

  const SelectTimeEvent(this.time);

  @override
  List<Object?> get props => [time];
}

// class ConfirmBookingEvent extends BookingEvent {
//   final String doctorId;
//   final String date;
//   final String time;
//   final double amount;

//   const ConfirmBookingEvent({
//     required this.doctorId,
//     required this.date,
//     required this.time,
//     required this.amount,
//   });

//   @override
//   List<Object?> get props => [doctorId, date, time, amount];
// }

class ConfirmBookingEvent extends BookingEvent {

  final String doctorId;

  final String doctorName;
  final String doctorImage;
  final String specialization;

  final String date;
  final String time;

  final double amount;


  const ConfirmBookingEvent({

    required this.doctorId,

    required this.doctorName,
    required this.doctorImage,
    required this.specialization,

    required this.date,
    required this.time,

    required this.amount,

  });


  @override
  List<Object?> get props => [

    doctorId,

    doctorName,
    doctorImage,
    specialization,

    date,
    time,

    amount,

  ];

}
class ResetBookingEvent extends BookingEvent {}

class RescheduleBookingEvent extends BookingEvent {
  final String appointmentId;
  final String date;
  final String time;

  const RescheduleBookingEvent({
    required this.appointmentId,
    required this.date,
    required this.time,
  });

  @override
  List<Object?> get props => [
    appointmentId,
    date,
    time,
  ];
}
