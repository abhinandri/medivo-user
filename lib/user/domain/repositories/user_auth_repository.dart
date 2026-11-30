abstract class UserAuthRepository {
  Future<void> login(String email, String password);

  Future<void> signup({
    required String name,
    required String email,
    required String password,
  });

  Future<void> signInWithGoogle();
}
