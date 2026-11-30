import '../entities/appointment_entity.dart';

abstract class AppointmentRepository {
  Future<List<AppointmentEntity>> getUserAppointments();

  Future<void> cancelAppointment(
    String appointmentId ,
  );

  Future<AppointmentEntity> getAppointmentById(
  String appointmentId,
);
 Future<void> rescheduleAppointment({
    required String appointmentId,
    required String date,
    required String time,
  });


}
