
import '../../domain/entities/doctor_entity.dart';

class DoctorModel extends DoctorEntity {
  const DoctorModel({
    required super.id,
    required super.name,
    required super.departmentName,
    required super.consultationFee,
    required super.experience,
    required super.profileImageUrl,
    required super.availability,
    required super.phoneNumber,

     required super.languages,
  required super.qualifications,
  });



  factory DoctorModel.fromMap(Map<String, dynamic> map) {
  return DoctorModel(
    id: map['id'] ?? '',
    name: map['name'] ?? '',
    departmentName: map['departmentName'] ?? '',

    consultationFee: (map['consultationFee'] as num?)?.toDouble() ?? 0.0,

    experience: map['experience']?.toString() ?? '',

    profileImageUrl: map['profileImageUrl'] ?? '',

    availability: map['availability'] != null
        ? Map<String, dynamic>.from(map['availability'])
        : null,

phoneNumber: map['phone']?.toString() ?? '',


 // 🔥 NEW
    languages: List<String>.from(map['languages'] ?? []),

    qualifications:
        List<Map<String, dynamic>>.from(map['qualifications'] ?? []),

  );
}
}