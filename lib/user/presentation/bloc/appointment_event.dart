import 'package:equatable/equatable.dart';


abstract class AppointmentEvent extends Equatable {

  const AppointmentEvent();


  @override
  List<Object?> get props => [];

}



class FetchAppointmentsEvent extends AppointmentEvent {

  const FetchAppointmentsEvent();

}

class CancelAppointmentEvent extends AppointmentEvent {


  final String appointmentId;


  const CancelAppointmentEvent(
    this.appointmentId,
  );


  @override
  List<Object?> get props => [
    appointmentId,
  ];

}