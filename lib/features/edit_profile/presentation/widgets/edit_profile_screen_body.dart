import 'package:exams_app/core/app_router/app_router.dart';
import 'package:exams_app/core/helpers/spacing.dart';
import 'package:exams_app/core/theming/app_strings.dart';
import 'package:exams_app/core/theming/colors_manger.dart';
import 'package:exams_app/core/widgets/custom_app_bar.dart';
import 'package:exams_app/features/edit_profile/presentation/view_model/get_user_info/get_user_info_events.dart';
import 'package:exams_app/features/edit_profile/presentation/view_model/get_user_info/get_user_info_states.dart';
import 'package:exams_app/features/edit_profile/presentation/view_model/get_user_info/get_user_info_view_model.dart';
import 'package:exams_app/features/edit_profile/presentation/view_model/logout/logout_events.dart'; // ✅ Added
import 'package:exams_app/features/edit_profile/presentation/view_model/logout/logout_states.dart'; // ✅ Added
import 'package:exams_app/features/edit_profile/presentation/view_model/logout/logout_view_model.dart'; // ✅ Added
import 'package:exams_app/features/edit_profile/presentation/view_model/update_profile/update_profile_events.dart';
import 'package:exams_app/features/edit_profile/presentation/view_model/update_profile/update_profile_states.dart';
import 'package:exams_app/features/edit_profile/presentation/view_model/update_profile/update_profile_view_model.dart';
import 'package:exams_app/features/edit_profile/presentation/widgets/email_field.dart';
import 'package:exams_app/features/edit_profile/presentation/widgets/phone_field.dart';
import 'package:exams_app/features/edit_profile/presentation/widgets/profile_logo.dart';
import 'package:exams_app/features/edit_profile/presentation/widgets/update_button.dart';
import 'package:exams_app/features/edit_profile/presentation/widgets/user_name_field.dart';
import 'package:exams_app/features/sign_up/presentation/views/widgets/name_fields_row.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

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
  final _formKey = GlobalKey<FormState>();

  String _originalUsername = '';
  String _originalFirstName = '';
  String _originalLastName = '';
  String _originalEmail = '';
  String _originalPhone = '';

  bool _dataLoaded = false;

  @override
  void initState() {
    super.initState();
    _usernameController.addListener(() => setState(() {}));
    _firstNameController.addListener(() => setState(() {}));
    _lastNameController.addListener(() => setState(() {}));
    _emailController.addListener(() => setState(() {}));
    _phoneController.addListener(() => setState(() {}));
  }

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

  bool get _hasChanges {
    return _usernameController.text != _originalUsername ||
        _firstNameController.text != _originalFirstName ||
        _lastNameController.text != _originalLastName ||
        _emailController.text != _originalEmail ||
        _phoneController.text != _originalPhone;
  }

  bool get _isFormValid {
    return _usernameController.text.isNotEmpty &&
        _firstNameController.text.isNotEmpty &&
        _lastNameController.text.isNotEmpty &&
        _emailController.text.isNotEmpty &&
        _phoneController.text.isNotEmpty &&
        _hasChanges;
  }

  void _handleUpdateProfile() {
    if (!_hasChanges) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('No changes detected'),
          backgroundColor: Colors.orange,
        ),
      );
      return;
    }

    if (_formKey.currentState?.validate() ?? false) {
      context.read<UpdateProfileViewModel>().doIntent(
            UpdateProfileEvent(
              username: _usernameController.text,
              firstName: _firstNameController.text,
              lastName: _lastNameController.text,
              email: _emailController.text,
              phone: _phoneController.text,
            ),
          );
    }
  }

  void _updateOriginalValues() {
    _originalUsername = _usernameController.text;
    _originalFirstName = _firstNameController.text;
    _originalLastName = _lastNameController.text;
    _originalEmail = _emailController.text;
    _originalPhone = _phoneController.text;
  }

  void _loadUserData(userInfo) {
    _usernameController.text = userInfo.username;
    _firstNameController.text = userInfo.firstName;
    _lastNameController.text = userInfo.lastName;
    _emailController.text = userInfo.email;
    _phoneController.text = userInfo.phone;
    _passwordController.text = "000000000";
    _updateOriginalValues();
    _dataLoaded = true;
  }

  void _showLogoutDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (dialogContext) => AlertDialog(
        backgroundColor: Colors.white,
        surfaceTintColor: Colors.white,
        title: const Text("Logout"),
        content: const Text("Are you sure you want to logout?"),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(dialogContext).pop(),
            child: const Text("Cancel", style: TextStyle(color: ColorsManager.textGrayDark)),
          ),
          TextButton(
            onPressed: () {
              Navigator.of(dialogContext).pop();
              context.read<LogoutViewModel>().doIntent(LogoutEvent());
            },
            child: const Text("Logout", style: TextStyle(color: Colors.red)),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return BlocListener<LogoutViewModel, LogoutStates>(
      listener: (context, state) {
        final logoutState = state.logoutState;

        if (logoutState?.isLoading == true) {
          showDialog(
            context: context,
            barrierDismissible: false,
            builder: (_) => const Center(child: CircularProgressIndicator()),
          );
        }

        if (logoutState?.data != null) {
          Navigator.of(context).pop();
          GoRouter.of(context).go(Routes.loginPath);
        }

        if (logoutState?.errorMessage != null) {
          Navigator.of(context).pop();
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text(logoutState!.errorMessage!),
              backgroundColor: Colors.red,
            ),
          );
        }
      },
      child: BlocConsumer<UpdateProfileViewModel, UpdateProfileStates>(
        listener: (context, updateState) {
          final updateProfileState = updateState.updateProfile;
          if (updateProfileState != null) {
            if (updateProfileState.data != null) {
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text(
                    updateProfileState.data?.message ??
                        'Profile updated successfully',
                  ),
                  backgroundColor: Colors.green,
                ),
              );
              _updateOriginalValues();
              context.read<GetUserInfoViewModel>().doIntent(GetUserInfoEvent());
            } else if (updateProfileState.errorMessage != null) {
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text(updateProfileState.errorMessage!),
                  backgroundColor: Colors.red,
                ),
              );
            }
          }
        },
        builder: (context, updateState) {
          final isUpdating = updateState.updateProfile?.isLoading ?? false;

          return BlocBuilder<GetUserInfoViewModel, GetUserInfoStates>(
            builder: (context, state) {
              if (state.getUserInfo?.isLoading == true) {
                return const Center(child: CircularProgressIndicator());
              }

              if (state.getUserInfo?.errorMessage != null) {
                return Center(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      const Icon(
                        Icons.error_outline,
                        size: 48,
                        color: Colors.red,
                      ),
                      verticalSpace(context, 16),
                      Text(
                        state.getUserInfo?.errorMessage ?? 'An error occurred',
                        textAlign: TextAlign.center,
                        style: const TextStyle(color: Colors.red),
                      ),
                    ],
                  ),
                );
              }

              final userInfo = state.getUserInfo?.data;

              if (userInfo != null && !_dataLoaded) {
                WidgetsBinding.instance.addPostFrameCallback((_) {
                  if (mounted) {
                    _loadUserData(userInfo);
                  }
                });
              }

              return SafeArea(
                child: Align(
                  alignment: Alignment.topCenter,
                  child: ConstrainedBox(
                    constraints: const BoxConstraints(maxWidth: 600),
                    child: Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 16),
                      child: Form(
                        key: _formKey,
                        child: SingleChildScrollView(
                          child: Column(
                            children: [
                              verticalSpace(context, 16),

                              Row(
                                children: [
                                  Expanded(
                                    child: CustomAppBar(
                                      title: AppStrings.profile,
                                      onBackPressed: () {
                                        context.pushNamed(Routes.homeName);
                                      },
                                    ),
                                  ),
                                  IconButton(
                                    onPressed: () => _showLogoutDialog(context),
                                    icon: const Icon(
                                      Icons.logout,
                                      color: ColorsManager.textBlack,
                                    ),
                                  ),
                                ],
                              ),

                              verticalSpace(context, 35),
                              ProfileLogo(userId: userInfo!.id),
                              verticalSpace(context, 24),
                              UserNameField(controller: _usernameController),
                              verticalSpace(context, 16),
                              NameFieldsRow(
                                firstNameController: _firstNameController,
                                lastNameController: _lastNameController,
                              ),
                              verticalSpace(context, 16),
                              EmailField(controller: _emailController),
                              verticalSpace(context, 16),
                              PhoneField(controller: _phoneController),
                              verticalSpace(context, 16),
                              PasswordField(controller: _passwordController),
                              verticalSpace(context, 40),
                              isUpdating
                                  ? const CircularProgressIndicator(
                                      color: ColorsManager.mainBlue,
                                    )
                                  : UpdateButton(
                                      onPressed: _isFormValid
                                          ? _handleUpdateProfile
                                          : () {},
                                      isEnabled: _isFormValid,
                                    ),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
              );
            },
          );
        },
      ),
    );
  }
}
