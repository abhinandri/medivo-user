import '../entities/doctor_entity.dart';
import '../repositories/doctor_repository.dart';

class GetApprovedDoctors {
  final DoctorRepository repository;

  GetApprovedDoctors(this.repository);

  Future<List<DoctorEntity>> call() async {
    return await repository.getApprovedDoctors();
  }
}