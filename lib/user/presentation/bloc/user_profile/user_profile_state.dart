enum UserProfileStatus {
  initial,
  loading,
  success,
  failure,
}

class UserProfileState {
  final String name;
  final String email;
  final String? photoUrl;
  final UserProfileStatus status;
  final String? error;

  const UserProfileState({
    this.name = '',
    this.email = '',
    this.photoUrl,
    this.status = UserProfileStatus.initial,
    this.error,
  });

  UserProfileState copyWith({
    String? name,
    String? email,
    String? photoUrl,
    UserProfileStatus? status,
    String? error,
  }) {
    return UserProfileState(
      name: name ?? this.name,
      email: email ?? this.email,
      photoUrl: photoUrl ?? this.photoUrl,
      status: status ?? this.status,
      error: error,
    );
  }
}