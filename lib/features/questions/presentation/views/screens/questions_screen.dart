import 'package:exams_app/config/di/di.dart';
import 'package:exams_app/features/questions/presentation/view_model/questions_view_model.dart';
import 'package:exams_app/features/questions/presentation/views/widgets/questions_screen_body.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class QuestionsScreen extends StatelessWidget {
  const QuestionsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => getIt<QuestionsViewModel>(),
      child: const QuestionsScreenBody(),
    );
  }
}
