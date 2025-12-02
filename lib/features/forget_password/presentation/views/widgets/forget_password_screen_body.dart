import 'dart:developer';

import 'package:exams_app/core/form_validator/form_validators.dart';
import 'package:exams_app/core/helpers/spacing.dart';
import 'package:exams_app/core/theming/app_strings.dart';
import 'package:exams_app/core/widgets/custom_app_bar.dart';
import 'package:exams_app/features/forget_password/presentation/view_model/forget_password_events.dart';
import 'package:exams_app/features/forget_password/presentation/view_model/forget_password_states.dart';
import 'package:exams_app/features/forget_password/presentation/view_model/forget_password_view_model.dart';
import 'package:exams_app/features/forget_password/presentation/views/widgets/containue_button.dart';
import 'package:exams_app/features/forget_password/presentation/views/widgets/email_field.dart';
import 'package:exams_app/features/forget_password/presentation/views/widgets/password_sub_tittle_text.dart';
import 'package:exams_app/features/forget_password/presentation/views/widgets/password_title_text.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class ForgetPasswordScreenBody extends StatefulWidget {
  final VoidCallback? onNext;
  const ForgetPasswordScreenBody({super.key, this.onNext});

  @override
  State<ForgetPasswordScreenBody> createState() =>
      _ForgetPasswordScreenBodyState();
}

class _ForgetPasswordScreenBodyState extends State<ForgetPasswordScreenBody> {
  bool _isDialogShown = false;

  @override
  Widget build(BuildContext context) {
    log("ForgetPasswordScreenBody build called");
    final viewModel = context.read<ForgetPasswordViewModel>();
    return SafeArea(
      child: Align(
        alignment: Alignment.topCenter,
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 600),
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: BlocConsumer<ForgetPasswordViewModel, ForgetPasswordStates>(
              listenWhen: (previous, current) {
                return previous.forgetPasswordState !=
                    current.forgetPasswordState;
              },
              listener: (context, state) {
                final forgetPasswordState = state.forgetPasswordState;

                if (forgetPasswordState?.isLoading ?? false) {
                  if (!_isDialogShown) {
                    log("📤 Showing loading dialog...");
                    _isDialogShown = true;
                    showDialog(
                      context: context,
                      barrierDismissible: false,
                      builder: (_) =>
                          Center(child: CircularProgressIndicator()),
                    ).then((_) => _isDialogShown = false);
                  }
                }

                if (forgetPasswordState?.data != null) {
                  log("✅ Success: ${forgetPasswordState?.data!.info}");

                  if (_isDialogShown) {
                    Navigator.pop(context);
                    _isDialogShown = false;
                  }

                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      content: Text(
                        forgetPasswordState!.data!.info ??
                            AppStrings.successCodeSent,
                        style: TextStyle(color: Colors.white),
                      ),
                      backgroundColor: Colors.green,
                      duration: Duration(seconds: 3),
                      behavior: SnackBarBehavior.floating,
                    ),
                  );

                  widget.onNext?.call();
                }

                if (forgetPasswordState?.errorMessage != null) {
                  log(" Error: ${forgetPasswordState?.errorMessage}");

                  if (_isDialogShown) {
                    Navigator.pop(context);
                    _isDialogShown = false;
                  }

                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      content: Text(
                        forgetPasswordState!.errorMessage!,
                        style: TextStyle(color: Colors.white),
                      ),
                      backgroundColor: Colors.red,
                      duration: Duration(seconds: 4),
                      behavior: SnackBarBehavior.floating,
                      action: SnackBarAction(
                        label: AppStrings.retry,
                        textColor: Colors.white,
                        onPressed: () {
                          final form = viewModel.formKey.currentState!;
                          if (form.validate()) {
                            viewModel.doIntent(ValidateEmailEvent());
                          }
                        },
                      ),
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
                        const Padding(
                          padding: EdgeInsets.only(left: 8, top: 16),
                          child: CustomAppBar(
                            title: AppStrings.passwordLabel,
                         
                          ),
                        ),
                        verticalSpace(context, 40),
                        const PasswordTitleText(),
                        verticalSpace(context, 16),
                        const PasswordSubTittleText(),
                        verticalSpace(context, 32),
                        EmailField(
                          validator: FormValidators.validateEmail,
                          textLabel: AppStrings.emailLabel,
                          textHint: AppStrings.emailHint,
                          controller: viewModel.emailController,
                        ),
                        verticalSpace(context, 48),
                        ContinueButton(
                          isEnabled: state.isEmailValid,
                          onPressed: () {
                            final form = viewModel.formKey.currentState!;
                            if (form.validate()) {
                              viewModel.doIntent(ValidateEmailEvent());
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
    );
  }
}
