import '../../domain/entities/user_profile_entity.dart';
import '../../domain/repositories/user_profile_repository.dart';
import '../data_resources/user_profile_remote_ds.dart';

class UserProfileRepositoryImpl implements UserProfileRepository {
  final UserProfileRemoteDataSource remoteDataSource;

  UserProfileRepositoryImpl(this.remoteDataSource);

  @override
  Future<UserProfileEntity> getUserProfile() async {
    final data = await remoteDataSource.getUserProfile();

    return UserProfileEntity(
      name: data['name'] ?? '',
      email: data['email'] ?? '',
      photoUrl: data['photoUrl'],
    );
  }

  @override
  Future<void> updateUserName(String name) {
    return remoteDataSource.updateUserName(name);
  }

  @override
  Future<String> updateProfileImage(String imagePath) {
    return remoteDataSource.updateProfileImage(imagePath);
  }
}