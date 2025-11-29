import 'package:exams_app/core/theming/colors_manger.dart';
import 'package:flutter/material.dart';

class CustomHorizontalDivider extends StatelessWidget {
  const CustomHorizontalDivider({super.key});

  @override
  Widget build(BuildContext context) {
    return Divider(
      radius: BorderRadius.circular(0.5),
      color: ColorsManager.horizontalDividerColor,
      thickness: 1,
    );
  }
}
