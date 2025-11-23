import 'package:exams_app/core/theming/styles.dart';
import 'package:flutter/material.dart';

class CustomTitle extends StatelessWidget {
  final String title;
  final TextAlign textAlign;

  const CustomTitle({
    super.key,
    required this.title,
    this.textAlign = TextAlign.start,
  });

  @override
  Widget build(BuildContext context) {
    return Text(
      title,
      style: TextStyles.font18Black,
      textAlign: textAlign,
    );
  }
}