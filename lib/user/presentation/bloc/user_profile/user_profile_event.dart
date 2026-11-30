abstract class UserProfileEvent {}

class LoadUserProfileEvent extends UserProfileEvent {}

class UpdateUserNameEvent extends UserProfileEvent {
  final String name;

  UpdateUserNameEvent(this.name);
}

class UpdateProfileImageEvent extends UserProfileEvent {
  final String imagePath;

  UpdateProfileImageEvent(this.imagePath);
}