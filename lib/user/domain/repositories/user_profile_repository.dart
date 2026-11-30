import 'package:user_app/user/domain/entities/user_profile_entity.dart';

abstract class UserProfileRepository {
  Future<UserProfileEntity> getUserProfile();

  Future<void> updateUserName(String name);

  Future<String> updateProfileImage(String imagePath);
}
