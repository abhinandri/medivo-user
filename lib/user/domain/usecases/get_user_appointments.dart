import '../entities/appointment_entity.dart';
import '../repositories/appointment_repository.dart';


class GetUserAppointments {

  final AppointmentRepository repository;


  GetUserAppointments(
    this.repository,
  );


  Future<List<AppointmentEntity>> call(){

    return repository.getUserAppointments();

  }

}