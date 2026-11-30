import '../repositories/user_auth_repository.dart';

class UserSignup {
  final UserAuthRepository repo;

  UserSignup(this.repo);

  Future<void> call({
    required String name,
    required String email,
    required String password,
  }) {
    return repo.signup(name: name, email: email, password: password);
  }
}
