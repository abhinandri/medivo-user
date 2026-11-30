import 'package:user_app/user/domain/repositories/user_auth_repository.dart';

class GoogleSignInUseCase {
  final UserAuthRepository repo;

  GoogleSignInUseCase(this.repo);

  Future<void> call() {
    return repo.signInWithGoogle();
  }
}
