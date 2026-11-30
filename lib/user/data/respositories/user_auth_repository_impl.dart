import '../../domain/repositories/user_auth_repository.dart';
import '../data_resources/user_auth_remote_ds.dart';

class UserAuthRepositoryImpl implements UserAuthRepository {
  final UserAuthRemoteDataSource remoteDS;

  UserAuthRepositoryImpl(this.remoteDS);

  @override
  Future<void> login(String email, String password) {
    return remoteDS.login(email, password);
  }

  @override
  Future<void> signup({
    required String name,
    required String email,
    required String password,
  }) {
    return remoteDS.signup(name: name, email: email, password: password);
  }

  @override
  Future<void> signInWithGoogle() async {
    await remoteDS.signInWithGoogle();
  }
}
