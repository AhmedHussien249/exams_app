import 'package:exams_app/core/theming/colors_manger.dart';
import 'package:flutter/material.dart';

class CustomVerticalDivider extends StatelessWidget {
  const CustomVerticalDivider({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(width: 1, height: 20, color: ColorsManager.textGrayLight);
  }
}
