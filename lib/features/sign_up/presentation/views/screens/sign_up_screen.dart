import 'dart:developer';

import 'package:exams_app/config/di/di.dart';
import 'package:exams_app/core/app_router/app_router.dart';
import 'package:exams_app/core/helpers/spacing.dart';
import 'package:exams_app/core/theming/app_strings.dart';
import 'package:exams_app/core/theming/colors_manger.dart';
import 'package:exams_app/features/sign_up/presentation/models/password_field_model.dart';
import 'package:exams_app/features/sign_up/presentation/view_model/sign_up_events.dart';
import 'package:exams_app/features/sign_up/presentation/view_model/sign_up_states.dart';
import 'package:exams_app/features/sign_up/presentation/view_model/sign_up_view_model.dart';
import 'package:exams_app/features/sign_up/presentation/views/widgets/already_have_account_text.dart';
import 'package:exams_app/features/sign_up/presentation/views/widgets/signup_button.dart';
import 'package:exams_app/features/sign_up/presentation/views/widgets/signup_form_fields.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import '../../../../../core/widgets/custom_app_bar.dart';

class SignupScreen extends StatelessWidget {
  const SignupScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => getIt<SignUpViewModel>(),
      child: const _SignupScreenView(),
    );
  }
}

class _SignupScreenView extends StatelessWidget {
  const _SignupScreenView();

  @override
  Widget build(BuildContext context) {
    final viewModel = context.read<SignUpViewModel>();

    return Scaffold(
      resizeToAvoidBottomInset: false,
      backgroundColor: ColorsManager.textWhite,
      body: SafeArea(
        child: BlocConsumer<SignUpViewModel, SignUpStates>(
          listener: (context, state) {
            final signUpState = state.signUpState;

            if (signUpState?.isLoading == true) {
              log("Showing loading dialog...");
            }

            if (signUpState?.data != null) {
              log("Sign up successful: ${signUpState?.data?.username}");
              GoRouter.of(context).pushReplacement(
                AppRouter.router.namedLocation(Routes.homeName),
              );
            }
            final errorMessage = signUpState?.errorMessage;

            if (errorMessage != null) {
              log("Sign up error: $errorMessage");
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text(errorMessage),
                  backgroundColor: Colors.red,
                ),
              );
            }
          },
          builder: (context, state) {
            return Align(
              alignment: Alignment.topCenter,
              child: ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 600),
                child: SingleChildScrollView(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 24,
                    vertical: 24,
                  ),
                  child: Form(
                    key: viewModel.formKey,
                    autovalidateMode: state.autovalidateMode,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        CustomAppBar(title: AppStrings.signUp),
                        verticalSpace(context, 24),
                        SignupFormFields(
                          userNameController: viewModel.userNameController,
                          firstNameController: viewModel.firstNameController,
                          lastNameController: viewModel.lastNameController,
                          emailController: viewModel.emailController,
                          phoneController: viewModel.phoneController,

                          passwordData: PasswordFieldData(
                            passwordController: viewModel.passwordController,
                            confirmPasswordController:
                                viewModel.confirmPasswordController,
                            isPasswordObscure: state.isPasswordObscure,
                            isConfirmPasswordObscure:
                                state.isConfirmPasswordObscure,
                            onPasswordVisibilityToggle: () {
                              viewModel.doIntent(TogglePasswordVisibility());
                            },
                            onConfirmPasswordVisibilityToggle: () {
                              viewModel.doIntent(
                                ToggleConfirmPasswordVisibility(),
                              );
                            },
                          ),
                        ),
                        verticalSpace(context, 48),
                        SignupButton(
                          onPressed: () {
                            viewModel.doIntent(ValidateAndSubmit());
                          },
                          isEnabled: state.isButtonEnabled,
                        ),
                        verticalSpace(context, 16),
                        const AlreadyHaveAccountText(),
                      ],
                    ),
                  ),
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}
