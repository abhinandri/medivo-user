import 'package:user_app/user/data/data_resources/department_remote_ds.dart';
import 'package:user_app/user/domain/repositories/department_repoistory.dart';

import '../../domain/entities/department.dart';

class DepartmentRepositoryImpl implements DepartmentRepository {
  final DepartmentRemoteDataSource remoteDS;

  DepartmentRepositoryImpl(this.remoteDS);

  @override
  Future<List<Department>> getDepartments() {
    return remoteDS.getDepartments();
  }
}
