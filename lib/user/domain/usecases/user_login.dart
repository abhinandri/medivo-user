import '../repositories/user_auth_repository.dart';

class UserLogin {
  final UserAuthRepository repo;

  UserLogin(this.repo);

  Future<void> call(String email, String password) {
    return repo.login(email, password);
  }
}
