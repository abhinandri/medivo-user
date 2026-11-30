import 'package:user_app/user/data/data_resources/appointment_remote_datasource.dart';

import '../../domain/entities/appointment_entity.dart';
import '../../domain/repositories/appointment_repository.dart';


class AppointmentRepositoryImpl 
    implements AppointmentRepository {


  final AppointmentRemoteDatasource remoteDatasource;


  AppointmentRepositoryImpl(
    this.remoteDatasource,
  );


  @override
  Future<List<AppointmentEntity>> getUserAppointments() async {

    return await remoteDatasource.getUserAppointments();

  }

  @override
Future<void> cancelAppointment(
    String appointmentId,
) async {

  return await remoteDatasource
      .cancelAppointment(
        appointmentId,
      );

}

@override
Future<AppointmentEntity> getAppointmentById(
  String appointmentId,
) async {
  return await remoteDatasource.getAppointmentById(
    appointmentId,
  );
}

@override
Future<void> rescheduleAppointment({
  required String appointmentId,
  required String date,
  required String time,
}) async {
  return remoteDatasource.rescheduleAppointment(
    appointmentId: appointmentId,
    date: date,
    time: time,
  );
}

}