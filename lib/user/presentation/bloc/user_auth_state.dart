enum AuthStatus { initial, loading, success, failure }

class UserAuthState {
  final String email;
  final String password;
  final String name;
  final AuthStatus status;
  final String? error;

  const UserAuthState({
    this.email = '',
    this.password = '',
    this.name = '',
    this.status = AuthStatus.initial,
    this.error,
  });

  UserAuthState copyWith({
    String? email,
    String? password,
    String? name,
    AuthStatus? status,
    String? error,
  }) {
    return UserAuthState(
      email: email ?? this.email,
      password: password ?? this.password,
      name: name ?? this.name,
      status: status ?? this.status,
      error: error,
    );
  }
}
