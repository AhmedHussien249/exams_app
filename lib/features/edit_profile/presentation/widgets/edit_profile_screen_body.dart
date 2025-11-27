import 'package:exams_app/core/helpers/spacing.dart';
import 'package:exams_app/core/theming/app_strings.dart';
import 'package:exams_app/features/edit_profile/presentation/view_model/get_user_info/get_user_info_states.dart';
import 'package:exams_app/features/edit_profile/presentation/view_model/get_user_info/get_user_info_view_model.dart';
import 'package:exams_app/features/edit_profile/presentation/widgets/custom_app_bar.dart';
import 'package:exams_app/features/edit_profile/presentation/widgets/email_field.dart';
import 'package:exams_app/features/edit_profile/presentation/widgets/phone_field.dart';
import 'package:exams_app/features/edit_profile/presentation/widgets/profile_logo.dart';
import 'package:exams_app/features/edit_profile/presentation/widgets/update_button.dart';
import 'package:exams_app/features/edit_profile/presentation/widgets/user_name_field.dart';
import 'package:exams_app/features/sign_up/presentation/views/widgets/name_fields_row.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class EditProfileScreenBody extends StatefulWidget {
  const EditProfileScreenBody({super.key});

  @override
  State<EditProfileScreenBody> createState() => _EditProfileScreenBodyState();
}

class _EditProfileScreenBodyState extends State<EditProfileScreenBody> {
  final TextEditingController _usernameController = TextEditingController();
  final TextEditingController _firstNameController = TextEditingController();
  final TextEditingController _lastNameController = TextEditingController();
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _phoneController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();

  @override
  void dispose() {
    _usernameController.dispose();
    _firstNameController.dispose();
    _lastNameController.dispose();
    _emailController.dispose();
    _phoneController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<GetUserInfoViewModel, GetUserInfoStates>(
      builder: (context, state) {
        // Handle loading state
        if (state.getUserInfo?.isLoading == true) {
          return const Center(child: CircularProgressIndicator());
        }

        // Handle error state
        if (state.getUserInfo?.errorMessage != null) {
          return Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Icon(Icons.error_outline, size: 48, color: Colors.red),
                verticalSpace(16),
                Text(
                  state.getUserInfo?.errorMessage ?? 'An error occurred',
                  textAlign: TextAlign.center,
                  style: const TextStyle(color: Colors.red),
                ),
              ],
            ),
          );
        }

        // Handle success state with data
        final userInfo = state.getUserInfo?.data;

        // Populate controllers with data when available
        if (userInfo != null) {
          _usernameController.text = userInfo.username;
          _firstNameController.text = userInfo.firstName;
          _lastNameController.text = userInfo.lastName;
          _emailController.text = userInfo.email;
          _phoneController.text = userInfo.phone;
          _passwordController.text = "0000000";
        }

        return SafeArea(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: SingleChildScrollView(
              child: Column(
                children: [
                  verticalSpace(16),
                  CustomAppBar(name: AppStrings.profile),
                  verticalSpace(35),
                  ProfileLogo(),
                  verticalSpace(24),
                  UserNameField(controller: _usernameController),
                  verticalSpace(16),
                  NameFieldsRow(
                    firstNameController: _firstNameController,
                    lastNameController: _lastNameController,
                  ),
                  verticalSpace(16),
                  EmailField(controller: _emailController),
                  verticalSpace(16),
                  PhoneField(controller: _phoneController),
                  verticalSpace(16),
                PasswordField(controller: _passwordController,),
                  verticalSpace(40),
                  UpdateButton(
                    onPressed: () {},
                    isEnabled: true,
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}
