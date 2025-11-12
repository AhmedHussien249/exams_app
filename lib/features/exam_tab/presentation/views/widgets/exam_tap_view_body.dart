import 'package:exams_app/core/helpers/spacing.dart';
import 'package:exams_app/features/exam_tab/presentation/view_model/exams_events.dart';
import 'package:exams_app/features/exam_tab/presentation/view_model/exams_states.dart';
import 'package:exams_app/features/exam_tab/presentation/view_model/exams_view_model.dart';
import 'package:exams_app/features/exam_tab/presentation/views/widgets/custom_app_bar.dart';
import 'package:exams_app/features/exam_tab/presentation/views/widgets/custom_title.dart';
import 'package:exams_app/features/exam_tab/presentation/views/widgets/list_view_exam_tap_builder.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class ExamTapViewBody extends StatelessWidget {
  const ExamTapViewBody({super.key});

  @override
  Widget build(BuildContext context) {
    final vm=context.read<ExamsViewModel>();
    vm.doIntent(GetAllExamsEvents());
    return SafeArea(
      child: Padding(
        padding: EdgeInsets.symmetric(horizontal: 16.0.h),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            verticalSpace(20.h),
            CustomAppBarr(title: "language"),
            verticalSpace(40.h),
            CustomTitle(title: "English"),
            verticalSpace(24.h),
            Expanded(
              child: BlocBuilder<ExamsViewModel, ExamsStates>(
                builder: (context, state) {
                  if (!(state.getAllExams?.isLoading ?? false) &&
                      state.getAllExams?.data != null &&
                      state.getAllExams!.data!.isNotEmpty) {
                    return ListViewTapExamBuilder(
                      
                      exams: state.getAllExams?.data??[],
                    );
                   
                  } else if (state.getAllExams?.errorMessage != null &&
                      state.getAllExams!.errorMessage!.isNotEmpty &&
                      !(state.getAllExams?.isLoading ?? false)) {
                    return Center(
                      child: Text(
                        state.getAllExams!.errorMessage!,
                        style: TextStyle(color: Colors.red),
                      ),
                    );
                }

                else{
                  return  Center(child: const CircularProgressIndicator());
                }
                }
              
              ),
            ),
          ],
        ),
      ),
    );
  }
}
