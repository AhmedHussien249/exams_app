import 'package:exams_app/core/helpers/spacing.dart';
import 'package:exams_app/core/theming/styles.dart';
import 'package:flutter/material.dart';

class RowItems extends StatelessWidget {
  const RowItems({super.key, required this.title, required this.imagePath});
  final String title;
  final String imagePath;
  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        horizontalSpace(context, 24),
        Padding(
          padding: const EdgeInsets.symmetric(vertical: 30),
          child: Image.network(imagePath, width: 50, height: 50),
        ),
        horizontalSpace(context, 8),
        Expanded(
          child: Padding(
            padding: const EdgeInsets.symmetric(vertical: 30),
            child: Text(
              title,
              style: TextStyles.font16Black(context),
              overflow: TextOverflow.ellipsis,
            ),
          ),
        ),
      ],
    );
  }
}
