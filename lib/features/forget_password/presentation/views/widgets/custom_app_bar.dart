import 'package:exams_app/core/theming/app_strings.dart';
import 'package:exams_app/core/theming/styles.dart';
import 'package:flutter/material.dart';

class CustomAppBar extends StatelessWidget {
  final VoidCallback? onBack;
  const CustomAppBar({super.key, this.onBack});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        InkWell(
          onTap: () {
            if (onBack != null) {
              onBack!();
            } else {
              Navigator.of(context).pop();
            }
          },
          child: const Padding(
            padding: EdgeInsets.only(right: 8),
            child: Icon(Icons.arrow_back),
          ),
        ),
        Text(AppStrings.passwordLabel, style: TextStyles.font20Black(context)),
      ],
    );
  }
}
