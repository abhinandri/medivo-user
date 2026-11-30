import '../repositories/appointment_repository.dart';

class RescheduleAppointment {
  final AppointmentRepository repository;

  RescheduleAppointment(this.repository);

  Future<void> call({
    required String appointmentId,
    required String date,
    required String time,
  }) {
    return repository.rescheduleAppointment(
      appointmentId: appointmentId,
      date: date,
      time: time,
    );
  }
}