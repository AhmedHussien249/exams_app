import 'package:exams_app/core/theming/styles.dart';
import 'package:flutter/material.dart';

class CustomTitle extends StatelessWidget {
  const CustomTitle({super.key, required this.title});
  final String title;
  @override
  Widget build(BuildContext context) {
    return Text(
      title,
      style: TextStyles.font18Black(context),
      textAlign: TextAlign.start,
    );
  }
}
