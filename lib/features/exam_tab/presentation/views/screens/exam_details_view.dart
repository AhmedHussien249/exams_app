import 'package:exams_app/features/exam_tab/presentation/views/widgets/exam_details_view_body.dart';
import 'package:flutter/material.dart';

class ExamDetailsView extends StatelessWidget {
  const ExamDetailsView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: ExamDetailsViewBody(),
    );
  }
}