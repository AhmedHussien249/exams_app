import 'package:exams_app/core/theming/app_strings.dart';
import 'package:exams_app/core/theming/styles.dart';
import 'package:flutter/material.dart';

class TextBrowseBySubject extends StatelessWidget {
  const TextBrowseBySubject({super.key});

  @override
  Widget build(BuildContext context) {
    return Text(
      HomeStrings.browseBySubject,
      style: TextStyles.font18Black(context),
    );
  }
}
