import 'package:exams_app/config/di/di.dart';
import 'package:exams_app/features/questions/presentation/view_model/questions_events.dart';
import 'package:exams_app/features/questions/presentation/view_model/questions_view_model.dart';
import 'package:exams_app/features/questions/presentation/views/widgets/questions_screen_body.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class QuestionsScreen extends StatelessWidget {
  const QuestionsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) =>
          getIt<QuestionsViewModel>()
            ..doIntent(LoadExamEvent("6700707030a3c3c1944a9c5d")),
      child: const QuestionsScreenBody(),
    );
  }
}
