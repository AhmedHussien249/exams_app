import 'package:exams_app/config/base_state/base_state.dart';
import 'package:exams_app/features/edit_profile/domain/entities/logout_entity.dart';

class LogoutStates {
  BaseState<LogoutEntity>? logoutState;

  LogoutStates({this.logoutState});

  LogoutStates copyWith({
    BaseState<LogoutEntity>? logoutState,
  }) {
    return LogoutStates(
      logoutState: logoutState ?? this.logoutState,
    );
  }
}
