import 'dart:developer';

import 'package:exams_app/core/app_router/app_router.dart';
import 'package:exams_app/core/helpers/spacing.dart';
import 'package:exams_app/core/theming/app_strings.dart';
import 'package:exams_app/core/theming/colors_manger.dart';
import 'package:exams_app/core/theming/styles.dart';
import 'package:exams_app/core/widgets/custom_app_bar.dart';
import 'package:exams_app/features/forget_password/presentation/view_model/forget_password_events.dart';
import 'package:exams_app/features/forget_password/presentation/view_model/forget_password_states.dart';
import 'package:exams_app/features/forget_password/presentation/view_model/forget_password_view_model.dart';
import 'package:exams_app/features/forget_password/presentation/views/widgets/containue_button.dart';
import 'package:exams_app/features/forget_password/presentation/views/widgets/didnot_recive_code.dart';
import 'package:exams_app/features/forget_password/presentation/views/widgets/pin_put.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class EmailVerificationScreenBody extends StatefulWidget {
  final VoidCallback? onNext;
  final VoidCallback? onBack;
  const EmailVerificationScreenBody({super.key, this.onNext, this.onBack});

  @override
  State<EmailVerificationScreenBody> createState() =>
      _EmailVerificationScreenBodyState();
}

class _EmailVerificationScreenBodyState
    extends State<EmailVerificationScreenBody> {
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
                  return previous.verifyResetCodeState !=
                      current.verifyResetCodeState;
                },
                listener: (context, state) {
                  final verifyResetCodeState = state.verifyResetCodeState;

                  if (verifyResetCodeState?.isLoading ?? false) {
                    if (!_isDialogShown) {
                      log("📤 Verifying code...");
                      _isDialogShown = true;
                      showDialog(
                        context: context,
                        barrierDismissible: false,
                        builder: (_) =>
                            Center(child: CircularProgressIndicator()),
                      ).then((_) => _isDialogShown = false);
                    }
                  }

                  if (verifyResetCodeState?.data != null) {
                    log(
                      " Code verified: ${verifyResetCodeState?.data!.status}",
                    );
                    if (_isDialogShown) {
                      Navigator.pop(context);
                      _isDialogShown = false;
                    }

                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        content: Text(
                          AppStrings.codeVerified +
                              (verifyResetCodeState?.data!.status ?? ''),
                          style: TextStyle(color: Colors.white),
                        ),
                        backgroundColor: Colors.green,
                        behavior: SnackBarBehavior.floating,
                      ),
                    );

                    widget.onNext?.call();
                  }

                  if (verifyResetCodeState?.errorMessage != null) {
                    log(" Verify error: ${verifyResetCodeState?.errorMessage}");

                    if (_isDialogShown) {
                      Navigator.pop(context);
                      _isDialogShown = false;
                    }

                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        content: Text(
                          verifyResetCodeState!.errorMessage!,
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
                    child: Column(
                      children: [
                        Padding(
                          padding: const EdgeInsets.only(left: 8, top: 16),
                          child: CustomAppBar(
                            title: AppStrings.emailVerification,
                            onBackPressed: () => Navigator.pushNamed(context, Routes.forgetPasswordFlowName),
                           
                          ),
                        ),
                        verticalSpace(context, 40),
                        Text(
                          AppStrings.emailVerification,
                          style: TextStyles.font18Black(context),
                        ),
                        verticalSpace(context, 16),
                        Text(
                          AppStrings.verificationInstruction,
                          style: TextStyles.font14GrayLight(
                            context,
                          ).copyWith(color: ColorsManager.textGrayDark),
                          textAlign: TextAlign.center,
                        ),
                        verticalSpace(context, 32),
                        BuildPinPut(controller: viewModel.verifyCodeController),
                        verticalSpace(context, 24),
                        DidnotReciveCode(
                          onTap: () {
                            final email =
                                viewModel.userEmail ??
                                viewModel.emailController.text.trim();

                            if (email.isEmpty) {
                              ScaffoldMessenger.of(context).showSnackBar(
                                SnackBar(
                                  content: Text(AppStrings.errorEmailNotFound),
                                  backgroundColor: Colors.red,
                                ),
                              );
                              return;
                            }

                            log("📤 Resending code to: $email");
                            viewModel.doIntent(ValidateEmailEvent());
                          },
                        ),
                        verticalSpace(context, 48),
                        ContinueButton(
                          isEnabled: state.isCodeValid,
                          onPressed: () {
                            final code = viewModel.verifyCodeController.text;
                            if (code.length == 6) {
                              final email = viewModel.userEmail ?? "";
                              log("📤 Verifying code: $code for email: $email");
                              viewModel.doIntent(VerifyCodeEvent(email, code));
                            } else {
                              ScaffoldMessenger.of(context).showSnackBar(
                                SnackBar(
                                  content: Text(
                                    AppStrings.validationEnterCompleteCode,
                                  ),
                                  backgroundColor: Colors.orange,
                                ),
                              );
                            }
                          },
                        ),
                      ],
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
