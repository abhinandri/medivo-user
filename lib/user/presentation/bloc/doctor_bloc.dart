import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:user_app/user/domain/usecases/get_approved_doctors.dart';
import 'doctor_event.dart';
import 'doctor_state.dart';

class DoctorBloc extends Bloc<DoctorEvent, DoctorState> {
  final GetApprovedDoctors getApprovedDoctors;

  DoctorBloc(this.getApprovedDoctors) : super(const DoctorState()) {
    on<LoadDoctorsEvent>(_onLoadDoctors);
    on<SearchDoctorsEvent>(_onSearchDoctors);

    on<FilterByDepartmentEvent>(_onFilterByDepartment);
    on<FilterByFeeEvent>(_onFilterByFee);
    on<ApplyFiltersEvent>(_onApplyFilters);
on<ClearFiltersEvent>(_onClearFilters);
  }

  // 🔥 LOAD DOCTORS FROM FIRESTORE
  // Future<void> _onLoadDoctors(
  //   LoadDoctorsEvent event,
  //   Emitter<DoctorState> emit,
  // ) async {
  //   emit(state.copyWith(isLoading: true));

  //   final doctors = await getApprovedDoctors();

  //   print("🔥 Doctors fetched: ${doctors.length}");

  //   emit(
  //     state.copyWith(
  //       isLoading: false,
  //       allDoctors: doctors,
  //       filteredDoctors: doctors,
  //     ),
  //   );
  // }
  Future<void> _onLoadDoctors(
  LoadDoctorsEvent event,
  Emitter<DoctorState> emit,
) async {
  try {
    emit(state.copyWith(isLoading: true));

    final doctors = await getApprovedDoctors();

    print("🔥 Doctors fetched: ${doctors.length}");

    emit(
      state.copyWith(
        isLoading: false,
        allDoctors: doctors,
        filteredDoctors: doctors,
      ),
    );
  } catch (e) {
    print("🔥 Doctor load error: $e");

    emit(state.copyWith(isLoading: false));
  }
}

  // 🔥 SEARCH
  void _onSearchDoctors(SearchDoctorsEvent event, Emitter<DoctorState> emit) {
    final query = event.query.toLowerCase();  

    if (query.isEmpty) {
      emit(state.copyWith(filteredDoctors: state.allDoctors));
      return;
    }

    final filtered = state.allDoctors.where((doc) {
      return doc.name.toLowerCase().contains(query) ||
          doc.departmentName.toLowerCase().contains(query);
    }).toList();

    emit(state.copyWith(filteredDoctors: filtered));
  }

void _onFilterByDepartment(
  FilterByDepartmentEvent event,
  Emitter<DoctorState> emit,
) {
  final updatedDepartments = Set<String>.from(state.selectedDepartments);

  if (updatedDepartments.contains(event.department)) {
    updatedDepartments.remove(event.department);
  } else {
    updatedDepartments.add(event.department);
  }

  emit(state.copyWith(selectedDepartments: updatedDepartments));
}

  // 🔥 Handles fee filtering
  void _onFilterByFee(FilterByFeeEvent event, Emitter<DoctorState> emit) {
    // 🧠 always filter from MASTER list
    final filtered = state.allDoctors.where((doc) {
      return doc.consultationFee <= event.maxFee;
    }).toList();

    // ✅ update state
    emit(state.copyWith(maxFee: event.maxFee, filteredDoctors: filtered));
  }

void _onApplyFilters(
  ApplyFiltersEvent event,
  Emitter<DoctorState> emit,
) {
  var doctors = state.allDoctors;

  // 🧠 filter by departments (multi)
  if (event.departments.isNotEmpty) {
    doctors = doctors.where((doc) {
      return event.departments.contains(doc.departmentName);
    }).toList();
  }

  // 💰 filter by fee
  if (event.maxFee != null) {
    doctors = doctors.where((doc) {
      return doc.consultationFee <= event.maxFee!;
    }).toList();
  }

  emit(
    state.copyWith(
      selectedDepartments: event.departments,
      maxFee: event.maxFee,
      filteredDoctors: doctors,
    ),
  );
}

void _onClearFilters(
  ClearFiltersEvent event,
  Emitter<DoctorState> emit,
) {
  emit(
    state.copyWith(
      selectedDepartments: {},
      maxFee: null,
      minExperience: null,
      filteredDoctors: state.allDoctors,
    ),
  );
}
}
