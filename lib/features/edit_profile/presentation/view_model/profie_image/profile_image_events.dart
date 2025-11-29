part of 'profile_image_view_model.dart';

sealed class ProfileImageEvents {}

class PickImageEvent extends ProfileImageEvents {
  final ImageSource source;
  final String userId;

  PickImageEvent({required this.source, required this.userId});
}

class LoadSavedImageEvent extends ProfileImageEvents {
  final String userId;

  LoadSavedImageEvent({required this.userId});
}
