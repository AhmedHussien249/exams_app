import 'package:exams_app/core/helpers/spacing.dart';
import 'package:exams_app/core/theming/app_strings.dart';
import 'package:exams_app/core/widgets/custom_app_bar.dart';
import 'package:exams_app/features/exam_tab/presentation/view_model/exams_states.dart';
import 'package:exams_app/features/exam_tab/presentation/view_model/exams_view_model.dart';
import 'package:exams_app/features/exam_tab/presentation/views/widgets/custom_title.dart';
import 'package:exams_app/features/exam_tab/presentation/views/widgets/list_view_exam_tap_builder.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class ExamTapViewBody extends StatelessWidget {
  const ExamTapViewBody({super.key, required this.subjectTitle});

  final String subjectTitle;

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 600),
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                verticalSpace(context, 20),
                const CustomAppBar(title: AppStrings.exams),
                verticalSpace(context, 40),
                CustomTitle(title: subjectTitle),
                verticalSpace(context, 24),
                Expanded(
                  child: BlocBuilder<ExamsViewModel, ExamsStates>(
                    builder: (context, state) {
                      if (!(state.getAllExams?.isLoading ?? false) &&
                          state.getAllExams?.data != null &&
                          state.getAllExams!.data!.isNotEmpty) {
                        return ListViewTapExamBuilder(
                          exams: state.getAllExams?.data ?? [],
                        );
                      } else if (state.getAllExams?.errorMessage != null &&
                          state.getAllExams!.errorMessage!.isNotEmpty &&
                          !(state.getAllExams?.isLoading ?? false)) {
                        return Center(
                          child: Text(
                            state.getAllExams!.errorMessage!,
                            style: const TextStyle(color: Colors.red),
                          ),
                        );
                      } else {
                        return const Center(child: CircularProgressIndicator());
                      }
                    },
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
