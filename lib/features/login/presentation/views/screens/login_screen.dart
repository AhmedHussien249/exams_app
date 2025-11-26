import 'package:exams_app/config/base_state/base_state.dart';
import 'package:exams_app/config/di/di.dart';
import 'package:exams_app/core/app_router/app_router.dart';
import 'package:exams_app/core/helpers/spacing.dart';
import 'package:exams_app/core/theming/app_strings.dart';
import 'package:exams_app/core/theming/colors_manger.dart';
import 'package:exams_app/features/login/domain/entity/user_entity.dart';
import 'package:exams_app/features/login/presentation/view_model/login_event.dart';
import 'package:exams_app/features/login/presentation/view_model/login_states.dart';
import 'package:exams_app/features/login/presentation/view_model/login_viewmodel.dart';
import 'package:exams_app/features/login/presentation/views/widgets/custom_app_bar.dart';
import 'package:exams_app/features/login/presentation/views/widgets/dont_have_account.dart';
import 'package:exams_app/features/login/presentation/views/widgets/email_and_password_fields.dart';
import 'package:exams_app/features/login/presentation/views/widgets/forget_password_and_remember.dart';
import 'package:exams_app/features/login/presentation/views/widgets/login_button.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';

class LoginScreen extends StatelessWidget {
  const LoginScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => getIt<LoginViewModel>(),
      child: const _LoginScreenBody(),
    );
  }
}

class _LoginScreenBody extends StatelessWidget {
  const _LoginScreenBody();

  void _handleLoginState(
    BuildContext context,
    BaseState<UserEntity>? loginState,
  ) {
    if (loginState == null || !context.mounted) return;

    if (loginState.isLoading ?? false) {
      showDialog(
        context: context,
        barrierDismissible: false,
        builder: (context) => Center(
          child: Semantics(
            label: AppStrings.loading,
            child: CircularProgressIndicator(),
          ),
        ),
      );
    } else {
      if (loginState.errorMessage != null) {
        if (context.canPop()) {
          context.pop();
        }
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(SnackBar(content: Text(loginState.errorMessage!)));
      } else if (loginState.data != null) {
        if (context.canPop()) {
          context.pop();
        }
        context.go(Routes.homePath);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final viewModel = context.read<LoginViewModel>();

    return Scaffold(
      backgroundColor: ColorsManager.textWhite,
      body: SafeArea(
        child: BlocConsumer<LoginViewModel, LoginStates>(
          listener: (context, state) {
            _handleLoginState(context, state.loginState);
          },
          builder: (context, state) {
            return SingleChildScrollView(
              padding: EdgeInsets.symmetric(horizontal: 24.w),
              child: Form(
                key: viewModel.formKey,
                autovalidateMode: state.autovalidateMode,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const CustomAppBar(
                      title: AppStrings.login,
                      showBackButton: true,
                    ),
                    verticalSpace(32),
                    EmailAndPasswordFields(
                      emailController: viewModel.emailController,
                      passwordController: viewModel.passwordController,

                      isPasswordObscure: state.isPasswordObscure,

                      onPasswordVisibilityToggle: () {
                        viewModel.doIntent(TogglePasswordVisibility());
                      },
                    ),
                    verticalSpace(16),
                    ForgetPasswordAndRememberRow(
                      rememberMe: state.isRememberMe,

                      onRememberMeChanged: (value) {
                        viewModel.doIntent(SetRememberMe(value));
                      },
                    ),
                    verticalSpace(48),
                    LoginButton(
                      isEnabled: state.isButtonEnabled,

                      onPressed: () {
                        viewModel.doIntent(ValidateAndSubmit());
                      },
                    ),
                    verticalSpace(16),
                    const DontHaveAccountText(),
                  ],
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}
