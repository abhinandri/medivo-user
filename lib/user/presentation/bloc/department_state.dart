import '../../domain/entities/department.dart';

enum DepartmentStatus { initial, loading, success, failure }

class DepartmentState {
  final DepartmentStatus status;
  final List<Department> departments;
  final String? error;

  const DepartmentState({
    this.status = DepartmentStatus.initial,
    this.departments = const [],
    this.error,
  });

  DepartmentState copyWith({
    DepartmentStatus? status,
    List<Department>? departments,
    String? error,
  }) {
    return DepartmentState(
      status: status ?? this.status,
      departments: departments ?? this.departments,
      error: error,
    );
  }
}
