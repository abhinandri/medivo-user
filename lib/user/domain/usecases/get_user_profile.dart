import 'package:user_app/user/domain/repositories/user_profile_repository.dart';
import 'package:user_app/user/domain/entities/user_profile_entity.dart';

class GetUserProfile {
  final UserProfileRepository repository;

  GetUserProfile(this.repository);

  Future<UserProfileEntity> call() {
    return repository.getUserProfile();
  }
}
