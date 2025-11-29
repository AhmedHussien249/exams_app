part of 'profile_image_view_model.dart';

class ProfileImageStates {
  final BaseState<String>? profileImageState;

  ProfileImageStates({this.profileImageState});

  factory ProfileImageStates.initial() {
    return ProfileImageStates(profileImageState: BaseState());
  }

  ProfileImageStates copyWith({BaseState<String>? profileImageState}) {
    return ProfileImageStates(
      profileImageState: profileImageState ?? this.profileImageState,
    );
  }
}
