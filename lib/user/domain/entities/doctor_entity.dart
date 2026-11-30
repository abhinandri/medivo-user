class DoctorEntity {
  final String id;
  final String name;
  final String departmentName;
  final double consultationFee;
  final String experience;
  final String profileImageUrl;
  final Map<String, dynamic>? availability;
  final String phoneNumber;

  // 🔥 NEW
  final List<String> languages;
  final List<Map<String, dynamic>> qualifications;


  const DoctorEntity({
    required this.id,
    required this.name,
    required this.departmentName,
    required this.consultationFee,
    required this.experience,
    required this.profileImageUrl,
    this.availability,
    required this.phoneNumber,

     required this.languages,
    required this.qualifications,
  });


  }

