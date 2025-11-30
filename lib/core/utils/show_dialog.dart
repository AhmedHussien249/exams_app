import 'package:exams_app/core/theming/app_strings.dart';
import 'package:exams_app/core/theming/colors_manger.dart';
import 'package:exams_app/core/widgets/app_text_button.dart';
import 'package:flutter/material.dart';

Future<void> showSessionExpiredDialog({
  required BuildContext context,
  required VoidCallback onLoginPressed,
}) {
  return showDialog(
    context: context,
    barrierDismissible: false,
    builder: (dialogContext) {
      return AlertDialog(
        backgroundColor: Colors.white,
        surfaceTintColor: Colors.white,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),

        title: const Text(
          AppStrings.sessionExpired,
          style: TextStyle(
            color: ColorsManager.textBlack,
            fontWeight: FontWeight.bold,
          ),
        ),

        content: const Text(
          AppStrings.sessionExpiredMessage,
          style: TextStyle(color: ColorsManager.textGrayDark, fontSize: 14),
        ),

        actions: [
          AppTextButton(
            buttonText: AppStrings.login,
            textStyle: const TextStyle(
              color: Colors.white,
              fontWeight: FontWeight.bold,
              fontSize: 16,
            ),
            onPressed: () {
              Navigator.of(dialogContext).pop();
              onLoginPressed();
            },
            borderRadius: 12,
          ),
        ],
      );
    },
  );
}
