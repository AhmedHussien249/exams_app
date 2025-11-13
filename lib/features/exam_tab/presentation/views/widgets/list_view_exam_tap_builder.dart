import 'package:exams_app/core/app_router/app_router.dart';
import 'package:exams_app/features/exam_tab/domain/entities/exam_entity.dart';
import 'package:exams_app/features/exam_tab/presentation/view_model/exams_events.dart';
import 'package:exams_app/features/exam_tab/presentation/view_model/exams_view_model.dart';
import 'package:exams_app/features/exam_tab/presentation/views/widgets/custom_tap_exam_item.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';

class ListViewTapExamBuilder extends StatelessWidget {
  const ListViewTapExamBuilder({super.key, required this.exams, this.onTap});
  final List<ExamEntity> exams;
  final void Function()? onTap;
  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      itemCount: exams.length,
      itemBuilder: (context, index) {
        final exam = exams[index];
        return Padding(
          padding: EdgeInsets.only(top: 16.h),
          child: CustomTapExamItem(
            onTap: () {
              context.read<ExamsViewModel>().doIntent(SelectExamEvent(exam));
              context.goNamed(Routes.examDetailsName,);
            },
            title: exams[index].title,
            duration: exams[index].duration,
            numberOfQuestions: exams[index].numberOfQuestions,
          ),
        );
      },
    );
  }
}
