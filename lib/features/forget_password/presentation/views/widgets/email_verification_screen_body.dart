import 'dart:developer';

import 'package:exams_app/core/helpers/spacing.dart';
import 'package:exams_app/core/theming/app_strings.dart';
import 'package:exams_app/core/theming/colors_manger.dart';
import 'package:exams_app/core/theming/styles.dart';
import 'package:exams_app/features/forget_password/presentation/view_model/forget_password_events.dart';
import 'package:exams_app/features/forget_password/presentation/view_model/forget_password_states.dart';
import 'package:exams_app/features/forget_password/presentation/view_model/forget_password_view_model.dart';
import 'package:exams_app/features/forget_password/presentation/views/widgets/containue_button.dart';
import 'package:exams_app/features/forget_password/presentation/views/widgets/custom_app_bar.dart';
import 'package:exams_app/features/forget_password/presentation/views/widgets/didnot_recive_code.dart';
import 'package:exams_app/features/forget_password/presentation/views/widgets/pin_put.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class EmailVerificationScreenBody extends StatelessWidget {
  final VoidCallback? onNext;
  final VoidCallback? onBack;
  const EmailVerificationScreenBody({super.key, this.onNext, this.onBack});

  @override
  Widget build(BuildContext context) {
    final viewModel = context.read<ForgetPasswordViewModel>();
    return Scaffold(
      backgroundColor: ColorsManager.textWhite,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: MultiBlocListener(
            listeners: [
              BlocListener<ForgetPasswordViewModel, ForgetPasswordStates>(
                listenWhen: (previous, current) =>
                    previous.verifyResetCodeState !=
                    current.verifyResetCodeState,
                listener: (context, state) {
                  final verifyResetCodeState = state.verifyResetCodeState;

                  if (verifyResetCodeState?.isLoading ?? false) {
                    log("📤 Verifying code...");
                    showDialog(
                      context: context,
                      barrierDismissible: false,
                      builder: (_) =>
                          Center(child: CircularProgressIndicator()),
                    );
                  } else if (verifyResetCodeState?.data != null) {
                    log(
                      " Code verified: ${verifyResetCodeState?.data!.status}",
                    );
                    if (Navigator.canPop(context)) {
                      Navigator.pop(context);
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

                    onNext?.call();
                  } else if (verifyResetCodeState?.errorMessage != null) {
                    log(" Verify error: ${verifyResetCodeState?.errorMessage}");

                    if (Navigator.canPop(context)) {
                      Navigator.pop(context);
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
              ),
              BlocListener<ForgetPasswordViewModel, ForgetPasswordStates>(
                listenWhen: (previous, current) =>
                    previous.resendCodeState != current.resendCodeState,
                listener: (context, state) {
                  final resendCodeState = state.resendCodeState;

                  if (resendCodeState?.isLoading ?? false) {
                    log("📤 Resending code...");
                    showDialog(
                      context: context,
                      barrierDismissible: false,
                      builder: (_) =>
                          Center(child: CircularProgressIndicator()),
                    );
                  } else if (resendCodeState?.data != null) {
                    log("✅ Resend Success: ${resendCodeState?.data!.info}");
                    if (Navigator.canPop(context)) {
                      Navigator.pop(context);
                    }
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        content: Text(
                          resendCodeState!.data!.info ??
                              AppStrings.successCodeSent,
                          style: TextStyle(color: Colors.white),
                        ),
                        backgroundColor: Colors.green,
                        behavior: SnackBarBehavior.floating,
                      ),
                    );
                    viewModel.doIntent(ResetResendCodeState());
                  } else if (resendCodeState?.errorMessage != null) {
                    log(" Resend Error: ${resendCodeState?.errorMessage}");
                    if (Navigator.canPop(context)) {
                      Navigator.pop(context);
                    }
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        content: Text(
                          resendCodeState!.errorMessage!,
                          style: TextStyle(color: Colors.white),
                        ),
                        backgroundColor: Colors.red,
                        behavior: SnackBarBehavior.floating,
                      ),
                    );
                  }
                },
              ),
            ],
            child: BlocBuilder<ForgetPasswordViewModel, ForgetPasswordStates>(
              builder: (context, state) {
                return SingleChildScrollView(
                  child: Column(
                    children: [
                      Padding(
                        padding: const EdgeInsets.only(left: 8, top: 16),
                        child: CustomAppBar(),
                      ),
                      verticalSpace(40),
                      Text(
                        AppStrings.emailVerification,
                        style: TextStyles.font18Black,
                      ),
                      verticalSpace(16),
                      Text(
                        AppStrings.verificationInstruction,
                        style: TextStyles.font14GrayLight.copyWith(
                          color: ColorsManager.textGrayDark,
                        ),
                        textAlign: TextAlign.center,
                      ),
                      verticalSpace(32),
                      BuildPinPut(controller: viewModel.verifyCodeController),
                      verticalSpace(24),
                      DidnotReciveCode(
                        onTap: () {
                          final email =
                              viewModel.userEmail ??
                              viewModel.emailController.text.trim();
                          if (email.isNotEmpty) {
                            viewModel.doIntent(ResendCodeEvent(email));
                          } else {
                            ScaffoldMessenger.of(context).showSnackBar(
                              SnackBar(
                                content: Text(AppStrings.errorEmailNotFound),
                                backgroundColor: Colors.red,
                              ),
                            );
                          }
                        },
                      ),
                      verticalSpace(48),
                      ContinueButton(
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
    );
  }
}
