import 'package:exams_app/features/exam_tab/domain/entities/exam_entity.dart';
import 'package:exams_app/features/exam_tab/presentation/views/widgets/exam_details_view_body.dart';
import 'package:flutter/material.dart';

class ExamDetailsView extends StatelessWidget {
  final ExamEntity exam;

  const ExamDetailsView({super.key, required this.exam});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: ExamDetailsViewBody(exam: exam),
    );
  }
}
