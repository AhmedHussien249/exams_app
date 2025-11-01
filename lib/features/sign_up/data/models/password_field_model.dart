// lib/core/models/password_field_data.dart

import 'package:flutter/material.dart';

class PasswordFieldData {
  final TextEditingController passwordController;
  final TextEditingController confirmPasswordController;
  final bool isPasswordObscure;
  final bool isConfirmPasswordObscure;
  final VoidCallback onPasswordVisibilityToggle;
  final VoidCallback onConfirmPasswordVisibilityToggle;

  const PasswordFieldData({
    required this.passwordController,
    required this.confirmPasswordController,
    required this.isPasswordObscure,
    required this.isConfirmPasswordObscure,
    required this.onPasswordVisibilityToggle,
    required this.onConfirmPasswordVisibilityToggle,
  });

  PasswordFieldData copyWith({
    TextEditingController? passwordController,
    TextEditingController? confirmPasswordController,
    bool? isPasswordObscure,
    bool? isConfirmPasswordObscure,
    VoidCallback? onPasswordVisibilityToggle,
    VoidCallback? onConfirmPasswordVisibilityToggle,
  }) {
    return PasswordFieldData(
      passwordController: passwordController ?? this.passwordController,
      confirmPasswordController:
          confirmPasswordController ?? this.confirmPasswordController,
      isPasswordObscure: isPasswordObscure ?? this.isPasswordObscure,
      isConfirmPasswordObscure:
          isConfirmPasswordObscure ?? this.isConfirmPasswordObscure,
      onPasswordVisibilityToggle:
          onPasswordVisibilityToggle ?? this.onPasswordVisibilityToggle,
      onConfirmPasswordVisibilityToggle:
          onConfirmPasswordVisibilityToggle ??
          this.onConfirmPasswordVisibilityToggle,
    );
  }
}
