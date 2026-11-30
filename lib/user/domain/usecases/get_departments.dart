import 'package:user_app/user/domain/repositories/department_repoistory.dart';

import '../entities/department.dart';

class GetDepartments {
  final DepartmentRepository repo;

  GetDepartments(this.repo);

  Future<List<Department>> call() {
    return repo.getDepartments();
  }
}
