import 'package:exams_app/config/di/di.dart';
import 'package:exams_app/features/questions/presentation/view_model/questions_events.dart';
import 'package:exams_app/features/questions/presentation/view_model/questions_view_model.dart';
import 'package:exams_app/features/questions/presentation/views/widgets/questions_screen_body.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class QuestionsScreen extends StatelessWidget {
  final String examId;
  const QuestionsScreen({super.key, required this.examId});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) =>
          getIt<QuestionsViewModel>()..doIntent(LoadExamEvent(examId)),
      child: QuestionsScreenBody(examId: examId),
    );
  }
}
