// import '../../domain/entities/doctor_entity.dart';

// class DoctorState {
//   final List<DoctorEntity> allDoctors;
//   final List<DoctorEntity> filteredDoctors;
//   final bool isLoading;

//   //currently selected department
//   final Set<String> selectDepartment;

//   //max fee filter
//   final double? maxFee;

//    final int? minExperience;
//   final String? selectedGender;


//   const DoctorState({
//     this.allDoctors = const [],
//     this.filteredDoctors = const [],
//     this.isLoading = false,
//     this.selectDepartment=const{},
//     this.maxFee,
//     this.minExperience,
//      this.selectedGender, required selectedDepartment,
//   });

// DoctorState copyWith({
//   List<DoctorEntity>? allDoctors,
//   List<DoctorEntity>? filteredDoctors,
//   bool? isLoading,
//   Set<String>? selectedDepartments,
//   double? maxFee,
//   int? minExperience,
//   String? selectedGender,
// }) {
//   return DoctorState(
//     allDoctors: allDoctors ?? this.allDoctors,
//     filteredDoctors: filteredDoctors ?? this.filteredDoctors,
//     isLoading: isLoading ?? this.isLoading,
//     selectedDepartment:
//         selectedDepartments ?? this.selectDepartment,
//     maxFee: maxFee ?? this.maxFee,
//     minExperience: minExperience ?? this.minExperience,
//     selectedGender: selectedGender ?? this.selectedGender,
//   );
// }
// }import '../../domain/entities/doctor_entity.dart';

import 'package:user_app/user/domain/entities/doctor_entity.dart';

class DoctorState {
  final List<DoctorEntity> allDoctors;
  final List<DoctorEntity> filteredDoctors;
  final bool isLoading;

  // ✅ multi department support
  final Set<String> selectedDepartments;

  // ✅ fee filter
  final double? maxFee;

  // ✅ experience filter
  final int? minExperience;

  const DoctorState({
    this.allDoctors = const [],
    this.filteredDoctors = const [],
    this.isLoading = false,
    this.selectedDepartments = const {},
    this.maxFee,
    this.minExperience,
  });

  DoctorState copyWith({
    List<DoctorEntity>? allDoctors,
    List<DoctorEntity>? filteredDoctors,
    bool? isLoading,
    Set<String>? selectedDepartments,
    double? maxFee,
    int? minExperience,
  }) {
    return DoctorState(
      allDoctors: allDoctors ?? this.allDoctors,
      filteredDoctors: filteredDoctors ?? this.filteredDoctors,
      isLoading: isLoading ?? this.isLoading,
      selectedDepartments:
          selectedDepartments ?? this.selectedDepartments,
      maxFee: maxFee ?? this.maxFee,
      minExperience: minExperience ?? this.minExperience,
    );
  }
}