import 'dart:developer';

import 'package:exams_app/core/app_router/app_router.dart';
import 'package:exams_app/core/form_validator/form_validators.dart';
import 'package:exams_app/core/helpers/spacing.dart';
import 'package:exams_app/core/theming/app_strings.dart';
import 'package:exams_app/core/theming/colors_manger.dart';
import 'package:exams_app/core/theming/styles.dart';
import 'package:exams_app/features/forget_password/presentation/view_model/forget_password_events.dart';
import 'package:exams_app/features/forget_password/presentation/view_model/forget_password_states.dart';
import 'package:exams_app/features/forget_password/presentation/view_model/forget_password_view_model.dart';
import 'package:exams_app/features/forget_password/presentation/views/widgets/containue_button.dart';
import 'package:exams_app/features/forget_password/presentation/views/widgets/custom_app_bar.dart';
import 'package:exams_app/features/forget_password/presentation/views/widgets/password_field.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

class ResetPasswordScreenBody extends StatelessWidget {
  final VoidCallback? onBack;
  final VoidCallback? onSuccess;
  const ResetPasswordScreenBody({super.key, this.onBack, this.onSuccess});

  @override
  Widget build(BuildContext context) {
    final viewModel = context.read<ForgetPasswordViewModel>();
    return Scaffold(
      backgroundColor: ColorsManager.textWhite,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: BlocConsumer<ForgetPasswordViewModel, ForgetPasswordStates>(
            listenWhen: (previous, current) =>
                previous.resetPasswordState != current.resetPasswordState &&
                previous.resendCodeState == current.resendCodeState,
            listener: (context, state) {
              if (state.resendCodeState?.isLoading == true ||
                  state.resendCodeState?.data != null) {
                return;
              }
              final resetPasswordState = state.resetPasswordState;
              if (resetPasswordState?.isLoading ?? false) {
                log("Showing loading dialog...");
              }
              if (resetPasswordState?.data != null) {
                log("${resetPasswordState?.data!.message}");
                GoRouter.of(context).pushReplacement(
                  AppRouter.router.namedLocation(Routes.loginName),
                );
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: Text(resetPasswordState!.data!.message),
                    backgroundColor: Colors.green,
                  ),
                );
              }

              if (resetPasswordState?.errorMessage != null) {
                log("Error: ${resetPasswordState?.errorMessage}");
                if (Navigator.canPop(context)) {
                  Navigator.pop(context);
                }
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: Text(resetPasswordState!.errorMessage!),
                    backgroundColor: Colors.red,
                  ),
                );
              }
            },
            builder: (context, state) {
              return SingleChildScrollView(
                child: Form(
                  key: viewModel.resetPasswordFormKey,
                  child: Column(
                    children: [
                      Padding(
                        padding: const EdgeInsets.only(left: 8, top: 16),
                        child: CustomAppBar(),
                      ),
                      verticalSpace(40),
                      Text(
                        AppStrings.resetPasswordTitle,
                        style: TextStyles.font18Black,
                      ),
                      verticalSpace(16),
                      Text(
                        AppStrings.resetPasswordSubTitle,
                        style: TextStyles.font14GrayLight.copyWith(
                          color: ColorsManager.textGrayDark,
                        ),
                        textAlign: TextAlign.center,
                      ),
                      verticalSpace(32),
                      PasswordField(
                        controller: viewModel.passwordController,
                        textHint: AppStrings.newPasswordHint,
                        textLabel: AppStrings.passwordLabel,
                        validator: (value) {
                          return FormValidators.validateConfirmPassword(
                            value,
                            viewModel.passwordController.text,
                          );
                        },
                        isObscureText: state.isNewPasswordObscure,
                        onToggleVisibility: () {
                          viewModel.doIntent(
                            ToggleNewPasswordVisibilityEvent(),
                          );
                        },
                      ),
                      verticalSpace(20),
                      PasswordField(
                        controller: viewModel.confirmPasswordController,
                        textHint: AppStrings.confirmPasswordHint,
                        textLabel: AppStrings.confirmPasswordHint,
                        validator: (value) {
                          return FormValidators.validateConfirmPassword(
                            value,
                            viewModel.passwordController.text,
                          );
                        },
                        isObscureText: state.isConfirmPasswordObscure,
                        onToggleVisibility: () {
                          viewModel.doIntent(
                            ToggleConfirmPasswordVisibilityEvent(),
                          );
                        },
                      ),
                      verticalSpace(48),
                      ContinueButton(
                        onPressed: () {
                          final form =
                              viewModel.resetPasswordFormKey.currentState!;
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
    );
  }
}
