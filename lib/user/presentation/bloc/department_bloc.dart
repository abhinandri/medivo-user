import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:user_app/user/domain/usecases/get_departments.dart';
import 'department_event.dart';
import 'department_state.dart';

class DepartmentBloc extends Bloc<DepartmentEvent, DepartmentState> {
  final GetDepartments getDepartments;

  DepartmentBloc(this.getDepartments)
      : super(const DepartmentState()) {
    on<LoadDepartments>(_onLoadDepartments);
  }

  Future<void> _onLoadDepartments(
    LoadDepartments event,
    Emitter<DepartmentState> emit,
  ) async {
    emit(state.copyWith(status: DepartmentStatus.loading));

    try {
      final data = await getDepartments();
      emit(state.copyWith(
        status: DepartmentStatus.success,
        departments: data,
      ));
    } catch (e) {
      emit(state.copyWith(
        status: DepartmentStatus.failure,
        error: e.toString(),
      ));
    }
  }
}
