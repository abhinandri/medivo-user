import '../repositories/appointment_repository.dart';


class CancelAppointment {


  final AppointmentRepository repository;


  CancelAppointment(
    this.repository,
  );


  Future<void> call(
    String appointmentId,
  ) {

    return repository.cancelAppointment(
      appointmentId,
    );

  }

}