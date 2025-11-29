import 'package:exams_app/core/helpers/spacing.dart';
import 'package:exams_app/core/theming/app_strings.dart';
import 'package:exams_app/core/theming/colors_manger.dart';
import 'package:exams_app/core/widgets/app_text_form.dart';
import 'package:exams_app/features/edit_profile/presentation/view_model/change_password/change_password_events.dart';
import 'package:exams_app/features/edit_profile/presentation/view_model/change_password/change_password_states.dart';
import 'package:exams_app/features/edit_profile/presentation/view_model/change_password/change_password_view_model.dart';
import 'package:exams_app/features/edit_profile/presentation/widgets/custom_app_bar.dart';
import 'package:exams_app/features/edit_profile/presentation/widgets/update_button.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class ResetPasswordScreenBody extends StatefulWidget {
  const ResetPasswordScreenBody({super.key});

  @override
  State<ResetPasswordScreenBody> createState() =>
      _ResetPasswordScreenBodyState();
}

class _ResetPasswordScreenBodyState extends State<ResetPasswordScreenBody> {
  final TextEditingController _currentPasswordController =
      TextEditingController();
  final TextEditingController _newPasswordController = TextEditingController();
  final TextEditingController _confirmPasswordController =
      TextEditingController();
  final _formKey = GlobalKey<FormState>();

  bool _isCurrentPasswordVisible = false;
  bool _isNewPasswordVisible = false;
  bool _isConfirmPasswordVisible = false;

  @override
  void initState() {
    super.initState();

    _currentPasswordController.addListener(() => setState(() {}));
    _newPasswordController.addListener(() => setState(() {}));
    _confirmPasswordController.addListener(() => setState(() {}));
  }

  @override
  void dispose() {
    _currentPasswordController.dispose();
    _newPasswordController.dispose();
    _confirmPasswordController.dispose();
    super.dispose();
  }

  bool get _isFormValid {
    return _currentPasswordController.text.isNotEmpty &&
        _newPasswordController.text.isNotEmpty &&
        _confirmPasswordController.text.isNotEmpty &&
        _newPasswordController.text == _confirmPasswordController.text;
  }

  void _handlePasswordChange() {
    if (_formKey.currentState?.validate() ?? false) {
      context.read<ChangePasswordViewModel>().doIntent(
        ChangePasswordEvent(
          oldPassword: _currentPasswordController.text,
          newPassword: _newPasswordController.text,
          confirmPassword: _confirmPasswordController.text,
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<ChangePasswordViewModel, ChangePasswordStates>(
      listener: (context, state) {
        final changePasswordState = state.changePassword;
        if (changePasswordState != null) {
          if (changePasswordState.data != null) {
            // Success
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text(
                  changePasswordState.data?.massage ??
                      AppStrings.successPasswordReset,
                ),
                backgroundColor: Colors.green,
              ),
            );

            _currentPasswordController.clear();
            _newPasswordController.clear();
            _confirmPasswordController.clear();

            Navigator.of(context).pop();
          } else if (changePasswordState.errorMessage != null) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text(changePasswordState.errorMessage!),
                backgroundColor: Colors.red,
              ),
            );
          }
        }
      },
      builder: (context, state) {
        final isLoading = state.changePassword?.isLoading ?? false;

        return SafeArea(
          child: Align(
            alignment: Alignment.topCenter,
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 600),
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16.0),
                child: Form(
                  key: _formKey,
                  child: Column(
                    children: [
                      verticalSpace(context, 20),
                      CustomAppBar(name: AppStrings.resetPasswordTitle),
                      verticalSpace(context, 32),
                      AppTextFormField(
                        controller: _currentPasswordController,
                        labelText: AppStrings.currentPasswordHint,
                        hintText: AppStrings.currentPasswordHint,
                        isObscureText: !_isCurrentPasswordVisible,
                        suffixIcon: IconButton(
                          icon: Icon(
                            _isCurrentPasswordVisible
                                ? Icons.visibility_outlined
                                : Icons.visibility_off_outlined,
                            color: ColorsManager.textGrayLight,
                          ),
                          onPressed: () {
                            setState(() {
                              _isCurrentPasswordVisible =
                                  !_isCurrentPasswordVisible;
                            });
                          },
                        ),
                        validator: (value) {
                          if (value == null || value.isEmpty) {
                            return AppStrings.passwordRequired;
                          }
                          return null;
                        },
                      ),
                      verticalSpace(context, 24),
                      AppTextFormField(
                        controller: _newPasswordController,
                        labelText: AppStrings.newPasswordHint,
                        hintText: AppStrings.newPasswordHint,
                        isObscureText: !_isNewPasswordVisible,
                        suffixIcon: IconButton(
                          icon: Icon(
                            _isNewPasswordVisible
                                ? Icons.visibility_outlined
                                : Icons.visibility_off_outlined,
                            color: ColorsManager.textGrayLight,
                          ),
                          onPressed: () {
                            setState(() {
                              _isNewPasswordVisible = !_isNewPasswordVisible;
                            });
                          },
                        ),
                        validator: (value) {
                          if (value == null || value.isEmpty) {
                            return AppStrings.passwordRequired;
                          }
                          if (value.length < 6) {
                            return AppStrings.passwordTooShort;
                          }
                          return null;
                        },
                      ),
                      verticalSpace(context, 24),
                      AppTextFormField(
                        controller: _confirmPasswordController,
                        labelText: AppStrings.confirmPasswordHint,
                        hintText: AppStrings.confirmPasswordHint,
                        isObscureText: !_isConfirmPasswordVisible,
                        suffixIcon: IconButton(
                          icon: Icon(
                            _isConfirmPasswordVisible
                                ? Icons.visibility_outlined
                                : Icons.visibility_off_outlined,
                            color: ColorsManager.textGrayLight,
                          ),
                          onPressed: () {
                            setState(() {
                              _isConfirmPasswordVisible =
                                  !_isConfirmPasswordVisible;
                            });
                          },
                        ),
                        validator: (value) {
                          if (value == null || value.isEmpty) {
                            return AppStrings.passwordRequired;
                          }
                          if (value != _newPasswordController.text) {
                            return AppStrings.passwordMismatch;
                          }
                          return null;
                        },
                      ),
                      verticalSpace(context, 54),
                      isLoading
                          ? const CircularProgressIndicator(
                              color: ColorsManager.mainBlue,
                            )
                          : UpdateButton(
                              onPressed: _handlePasswordChange,
                              isEnabled: _isFormValid,
                            ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        );
      },
    );
  }
}
