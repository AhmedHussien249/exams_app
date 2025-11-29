import 'dart:developer';

import 'package:exams_app/core/app_router/app_router.dart';
import 'package:exams_app/core/form_validator/form_validators.dart';
import 'package:exams_app/core/helpers/spacing.dart';
import 'package:exams_app/core/theming/app_strings.dart';
import 'package:exams_app/core/theming/colors_manger.dart';
import 'package:exams_app/core/theming/styles.dart';
import 'package:exams_app/core/widgets/app_text_form.dart';
import 'package:exams_app/features/forget_password/presentation/view_model/forget_password_events.dart';
import 'package:exams_app/features/forget_password/presentation/view_model/forget_password_states.dart';
import 'package:exams_app/features/forget_password/presentation/view_model/forget_password_view_model.dart';
import 'package:exams_app/features/forget_password/presentation/views/widgets/containue_button.dart';
import 'package:exams_app/features/forget_password/presentation/views/widgets/custom_app_bar.dart';
import 'package:exams_app/features/forget_password/presentation/views/widgets/password_sub_tittle_text.dart';
import 'package:exams_app/features/forget_password/presentation/views/widgets/password_title_text.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

class ResetPasswordScreenBody extends StatefulWidget {
  final VoidCallback? onBack;
  const ResetPasswordScreenBody({super.key, this.onBack});

  @override
  State<ResetPasswordScreenBody> createState() =>
      _ResetPasswordScreenBodyState();
}

class _ResetPasswordScreenBodyState extends State<ResetPasswordScreenBody> {
  bool _isDialogShown = false;

  @override
  Widget build(BuildContext context) {
    final viewModel = context.read<ForgetPasswordViewModel>();
    return Scaffold(
      backgroundColor: ColorsManager.textWhite,
      body: SafeArea(
        child: Align(
          alignment: Alignment.topCenter,
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 600),
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: BlocConsumer<ForgetPasswordViewModel, ForgetPasswordStates>(
                listenWhen: (previous, current) {
                  return previous.resetPasswordState !=
                      current.resetPasswordState;
                },
                listener: (context, state) {
                  final resetPasswordState = state.resetPasswordState;

                  if (resetPasswordState?.isLoading ?? false) {
                    if (!_isDialogShown) {
                      log("📤 Resetting password...");
                      _isDialogShown = true;
                      showDialog(
                        context: context,
                        barrierDismissible: false,
                        builder: (_) =>
                            Center(child: CircularProgressIndicator()),
                      ).then((_) => _isDialogShown = false);
                    }
                  }

                  if (resetPasswordState?.data != null) {
                    log(
                      " Password reset success: ${resetPasswordState?.data!.message}",
                    );

                    if (_isDialogShown) {
                      Navigator.pop(context);
                      _isDialogShown = false;
                    }

                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        content: Text(
                          AppStrings.successPasswordReset,
                          style: TextStyle(color: Colors.white),
                        ),
                        backgroundColor: Colors.green,
                        behavior: SnackBarBehavior.floating,
                      ),
                    );

                    context.goNamed(Routes.loginName);
                  }

                  if (resetPasswordState?.errorMessage != null) {
                    log(" Reset error: ${resetPasswordState?.errorMessage}");

                    if (_isDialogShown) {
                      Navigator.pop(context);
                      _isDialogShown = false;
                    }

                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        content: Text(
                          resetPasswordState!.errorMessage!,
                          style: TextStyle(color: Colors.white),
                        ),
                        backgroundColor: Colors.red,
                        duration: Duration(seconds: 4),
                        behavior: SnackBarBehavior.floating,
                      ),
                    );
                  }
                },
                builder: (context, state) {
                  return SingleChildScrollView(
                    padding: const EdgeInsets.symmetric(vertical: 24),
                    child: Form(
                      key: viewModel.formKey,
                      child: Column(
                        children: [
                          Padding(
                            padding: const EdgeInsets.only(left: 8, top: 16),
                            child: CustomAppBar(onBack: widget.onBack),
                          ),
                          verticalSpace(context, 40),
                          Text(
                            AppStrings.resetPasswordTitle,
                            style: TextStyles.font18Black(context),
                          ),
                          verticalSpace(context, 16),
                          Text(
                            AppStrings.resetPasswordSubTitle,
                            style: TextStyles.font14GrayLight(
                              context,
                            ).copyWith(color: ColorsManager.textGrayDark),
                            textAlign: TextAlign.center,
                          ),
                          verticalSpace(context, 32),
                          const PasswordTitleText(),
                          verticalSpace(context, 16),
                          AppTextFormField(
                            hintText: AppStrings.passwordHint,
                            validator: FormValidators.validatePassword,
                            isObscureText: state.isNewPasswordObscure,
                            suffixIcon: GestureDetector(
                              onTap: () {
                                viewModel.doIntent(
                                  ToggleNewPasswordVisibilityEvent(),
                                );
                              },
                              child: Icon(
                                state.isNewPasswordObscure
                                    ? Icons.visibility_off
                                    : Icons.visibility,
                              ),
                            ),
                            controller: viewModel.passwordController,
                          ),
                          verticalSpace(context, 16),
                          const PasswordSubTittleText(),
                          verticalSpace(context, 16),
                          AppTextFormField(
                            hintText: AppStrings.confirmPasswordHint,
                            validator: (value) {
                              return FormValidators.validateConfirmPassword(
                                value,
                                viewModel.passwordController.text,
                              );
                            },
                            isObscureText: state.isConfirmPasswordObscure,
                            suffixIcon: GestureDetector(
                              onTap: () {
                                viewModel.doIntent(
                                  ToggleConfirmPasswordVisibilityEvent(),
                                );
                              },
                              child: Icon(
                                state.isConfirmPasswordObscure
                                    ? Icons.visibility_off
                                    : Icons.visibility,
                              ),
                            ),
                            controller: viewModel.confirmPasswordController,
                          ),
                          verticalSpace(context, 48),
                          ContinueButton(
                            isEnabled: state.isPasswordValid,
                            onPressed: () {
                              final form = viewModel.formKey.currentState!;
                              if (form.validate()) {
                                viewModel.doIntent(
                                  ResetPasswordEvent(
                                    viewModel.userEmail ?? "",
                                    viewModel.passwordController.text,
                                    viewModel.confirmPasswordController.text,
                                  ),
                                );
                              }
                            },
                          ),
                        ],
                      ),
                    ),
                  );
                },
              ),
            ),
          ),
        ),
      ),
    );
  }
}
