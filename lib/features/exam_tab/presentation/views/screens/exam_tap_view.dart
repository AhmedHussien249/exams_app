import 'package:exams_app/features/exam_tab/presentation/views/widgets/exam_tap_view_body.dart';
import 'package:flutter/material.dart';

class ExamTapView extends StatelessWidget {
  const ExamTapView({super.key, required this.subjectTitle});

  final String subjectTitle;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: ExamTapViewBody(subjectTitle: subjectTitle),
    );
  }
}
