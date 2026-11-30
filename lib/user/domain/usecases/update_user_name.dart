import 'package:user_app/user/domain/repositories/user_profile_repository.dart';

class UpdateUserName {
  final UserProfileRepository repository;

  UpdateUserName(this.repository);

  Future<void> call(String name) {
    return repository.updateUserName(name);
  }
}
