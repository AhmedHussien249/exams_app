import 'package:exams_app/core/theming/styles.dart';
import 'package:flutter/material.dart';

class CustomAppBar extends StatelessWidget {
  const CustomAppBar({super.key, required this.name});
  final String name;
  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Padding(
          padding: const EdgeInsets.only(right: 8),
          child: const Icon(Icons.arrow_back),
        ),
        Text(name, style: TextStyles.font20Black),
      ],
    );
  }
}
