abstract class DoctorEvent {}

class LoadDoctorsEvent extends DoctorEvent {}

class SearchDoctorsEvent extends DoctorEvent {
  final String query;

  SearchDoctorsEvent(this.query);
}

class FilterByDepartmentEvent extends DoctorEvent {
  final String department;

  FilterByDepartmentEvent(this.department);
}

class FilterByFeeEvent extends DoctorEvent {
  final double maxFee;
  FilterByFeeEvent(this.maxFee);
}

//toggle department(multi select)
class ToggleDepartmentEvent extends DoctorEvent {
  final String depratment;
  ToggleDepartmentEvent(this.depratment);
}



// set fee
class SetMaxFeeEvent extends DoctorEvent {
  final double fee;
  SetMaxFeeEvent(this.fee);
}

// set experience
class SetMinExperienceEvent extends DoctorEvent {
  final int experience;
  SetMinExperienceEvent(this.experience);
}

// set gender
// class SetGenderEvent extends DoctorEvent {
//   final String gender;
//   SetGenderEvent(this.gender);
// }

// APPLY FILTERS (important)
class ApplyFiltersEvent extends DoctorEvent {
  final Set<String> departments;
  final double? maxFee;

   ApplyFiltersEvent({
    required this.departments,
    this.maxFee,
  });
}

// CLEAR FILTERS
class ClearFiltersEvent extends DoctorEvent {}