import 'package:flutter/material.dart';
import 'package:exams_app/features/questions/presentation/views/widgets/time_out_dialog.dart';

void showExamTimeoutDialog({
  required BuildContext context,
  required VoidCallback onViewScore,
}) {
  showDialog(
    context: context,
    barrierDismissible: false,
    builder: (dialogContext) => TimeoutDialog(
      onViewScore: () {
        Navigator.of(dialogContext).pop();
        onViewScore();
      },
    ),
  );
}
