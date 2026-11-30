import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:user_app/user/domain/usecases/get_user_profile.dart';
import 'package:user_app/user/domain/usecases/update_profile_image.dart';
import 'package:user_app/user/domain/usecases/update_user_name.dart';


import 'user_profile_event.dart';
import 'user_profile_state.dart';

class UserProfileBloc
    extends Bloc<UserProfileEvent, UserProfileState> {
  final GetUserProfile getUserProfile;
  final UpdateUserName updateUserName;
  final UpdateProfileImage updateProfileImage;

  UserProfileBloc({
    required this.getUserProfile,
    required this.updateUserName,
    required this.updateProfileImage,
  }) : super(const UserProfileState()) {

    on<LoadUserProfileEvent>(_onLoadProfile);

    on<UpdateUserNameEvent>(_onUpdateName);

    on<UpdateProfileImageEvent>(_onUpdateImage);
  }

  Future<void> _onLoadProfile(
    LoadUserProfileEvent event,
    Emitter<UserProfileState> emit,
  ) async {
    emit(
      state.copyWith(
        status: UserProfileStatus.loading,
      ),
    );

    try {
      final profile = await getUserProfile();

      emit(
        state.copyWith(
          name: profile.name,
          email: profile.email,
          photoUrl: profile.photoUrl,
          status: UserProfileStatus.success,
        ),
      );
    } catch (e) {
      emit(
        state.copyWith(
          status: UserProfileStatus.failure,
          error: e.toString(),
        ),
      );
    }
  }

  Future<void> _onUpdateName(
    UpdateUserNameEvent event,
    Emitter<UserProfileState> emit,
  ) async {
    try {
      await updateUserName(event.name);

      emit(
        state.copyWith(
          name: event.name,
          status: UserProfileStatus.success,
        ),
      );
    } catch (e) {
      emit(
        state.copyWith(
          status: UserProfileStatus.failure,
          error: e.toString(),
        ),
      );
    }
  }

  Future<void> _onUpdateImage(
    UpdateProfileImageEvent event,
    Emitter<UserProfileState> emit,
  ) async {
    try {
      emit(
        state.copyWith(
          status: UserProfileStatus.loading,
        ),
      );

      final photoUrl = await updateProfileImage(
        event.imagePath,
      );

      emit(
        state.copyWith(
          photoUrl: photoUrl,
          status: UserProfileStatus.success,
        ),
      );
    } catch (e) {
      emit(
        state.copyWith(
          status: UserProfileStatus.failure,
          error: e.toString(),
        ),
      );
    }
  }
}