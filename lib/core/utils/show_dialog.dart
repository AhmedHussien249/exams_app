import 'package:flutter/material.dart';
import 'package:exams_app/core/theming/colors_manger.dart';
import 'package:exams_app/core/widgets/app_text_button.dart';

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
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16),
        ),

        title: const Text(
          "Session Expired",
          style: TextStyle(
            color: ColorsManager.textBlack,
            fontWeight: FontWeight.bold,
          ),
        ),

        content: const Text(
          "Your session has expired. Please log in again to continue.",
          style: TextStyle(
            color: ColorsManager.textGrayDark,
            fontSize: 14,
          ),
        ),

        actions: [
          AppTextButton(
            buttonText: "Log In",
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
