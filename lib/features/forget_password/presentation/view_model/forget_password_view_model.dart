import 'package:exams_app/config/base_response/base_response.dart';
import 'package:exams_app/config/base_state/base_state.dart';
import 'package:exams_app/features/forget_password/Domain/entities/forget_password_entity.dart';
import 'package:exams_app/features/forget_password/Domain/entities/reset_password_entity.dart';
import 'package:exams_app/features/forget_password/Domain/entities/verifiy_reset_code_entity.dart';
import 'package:exams_app/features/forget_password/Domain/use_cases/forget_password_use_case.dart';
import 'package:exams_app/features/forget_password/presentation/view_model/forget_password_events.dart';
import 'package:exams_app/features/forget_password/presentation/view_model/forget_password_states.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class ForgetPasswordViewModel extends Cubit<ForgetPasswordStates> {
  final ForgetPasswordUseCase _forgetPasswordUseCase;
  ForgetPasswordViewModel(this._forgetPasswordUseCase):super(ForgetPasswordStates());
   
  void doIntent(ForgetPasswordEvent event) {
    switch (event) {
      case SubmitEmailEvent():
        _forgetPassword(event);
      case VerifyCodeEvent():
        _verifyResetCode(event);
      case ResetPasswordEvent():
        _resetPassword(event);
    }
  }

  Future<void> _forgetPassword(SubmitEmailEvent event) async {
    emit(state.copyWith(forgetPasswordState: BaseState<ForgetPasswordEntity>(isLoading: true)));
    final response=await _forgetPasswordUseCase.callForgetPassword(event.email);
    switch(response) {
      case SuccessResponse<ForgetPasswordEntity>():
        emit(state.copyWith(forgetPasswordState: BaseState<ForgetPasswordEntity>(isLoading: false,data: response.data),currentEmail: event.email));
      case ErrorResponse<ForgetPasswordEntity>():
      emit(state.copyWith(forgetPasswordState: BaseState(isLoading: false,errorMessage: response.errorMessage)));
        
    }

  }
  Future<void> _verifyResetCode(VerifyCodeEvent event) async {
    emit(state.copyWith(verifyResetCodeState: BaseState<VerifyResetCodeEntity>(isLoading: true)));
    final response= await _forgetPasswordUseCase.callVerifyResetCode(event.code);
    switch(response)
    {
      
      case SuccessResponse<VerifyResetCodeEntity>():
       emit(state.copyWith(verifyResetCodeState: BaseState<VerifyResetCodeEntity>(isLoading: false,data: response.data)));
      case ErrorResponse<VerifyResetCodeEntity>():
      emit(state.copyWith(verifyResetCodeState: BaseState<VerifyResetCodeEntity>(isLoading: false,errorMessage: response.errorMessage),));

        
    }
  }
  Future<void> _resetPassword(ResetPasswordEvent event) async {
  // Emit loading state
  emit(state.copyWith(
    resetPasswordState: BaseState<ResetPasswordEntity>(isLoading: true),
  ));

  // Call the use case
  final response = await _forgetPasswordUseCase.callResetPassword(
    event.email,event.newPassword
  );

  
  switch (response) {
    case SuccessResponse<ResetPasswordEntity>():
      emit(state.copyWith(
        resetPasswordState: BaseState<ResetPasswordEntity>(
          isLoading: false,
          data: response.data,
        ),
      ));

    case ErrorResponse<ResetPasswordEntity>():
      emit(state.copyWith(
        resetPasswordState: BaseState<ResetPasswordEntity>(
          isLoading: false,
          errorMessage: response.errorMessage,
        ),
      ));
  }
}

}
