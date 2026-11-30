import 'package:user_app/user/domain/repositories/user_profile_repository.dart';

class UpdateProfileImage {
  final UserProfileRepository repository;

  UpdateProfileImage(this.repository);

  Future<String> call(String imagePath) {
    return repository.updateProfileImage(imagePath);
  }
}
