import 'package:exams_app/core/helpers/spacing.dart';
import 'package:exams_app/core/theming/styles.dart';
import 'package:exams_app/features/subject_tab/domain/entities/exam_entity.dart';
import 'package:exams_app/features/subject_tab/presentation/view_model/exams_events.dart';
import 'package:exams_app/features/subject_tab/presentation/view_model/exams_states.dart';
import 'package:exams_app/features/subject_tab/presentation/view_model/exams_view_model.dart';
import 'package:exams_app/features/subject_tab/presentation/views/widgets/subject_card_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:exams_app/config/di/di.dart';

class SubjectSelectionScreen extends StatelessWidget {
  const SubjectSelectionScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final examsCubit = getIt<ExamsCubit>(); 

    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 16.w),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              verticalSpace(20.h),
              Text("Explore", style: TextStyles.font20Black),
              verticalSpace(24.h),
              Text("Languages", style: TextStyles.font18Black),
              verticalSpace(16.h),
              
              BlocBuilder<ExamsCubit, ExamsStates>(
                bloc: examsCubit, // ← أضيفي الـ bloc هنا
                builder: (context, state) {
                  final loadAllExamsState = state.loadAllExamsState;
                  
                  if (loadAllExamsState != null && 
                      !(loadAllExamsState.isLoading ?? false) &&
                      loadAllExamsState.data != null &&
                      loadAllExamsState.data!.isNotEmpty) {
                    
                    final subjects = _getUniqueSubjects(loadAllExamsState.data!);
                    
                    return Expanded(
                      child: ListView.builder(
                        itemCount: subjects.length,
                        itemBuilder: (context, index) {
                          return Padding(
                            padding: EdgeInsets.only(bottom: 12.h),
                            child: SubjectCardWidget(
                              subjectName: subjects[index],
                              onTap: () {
                                examsCubit.doIntent( // ← استخدمي examsCubit بدل context.read
                                  DoLoadExamsBySubjectEvent(subjects[index]),
                                );
                              },
                            ),
                          );
                        },
                      ),
                    );
                  } else if (loadAllExamsState != null &&
                      loadAllExamsState.errorMessage != null &&
                      loadAllExamsState.errorMessage!.isNotEmpty &&
                      !(loadAllExamsState.isLoading ?? false)) {
                    return Expanded(
                      child: Center(
                        child: Text(
                          loadAllExamsState.errorMessage!,
                          style: TextStyle(color: Colors.red),
                        ),
                      ),
                    );
                  } else {
                    return Expanded(
                      child: Center(child: CircularProgressIndicator()),
                    );
                  }
                },
              ),
            ],
          ),
        ),
      ),
    );
  }

  List<String> _getUniqueSubjects(List<ExamEntity> exams) {
    final subjects = exams.map((exam) => exam.subject ?? '').where((subject) => subject.isNotEmpty).toSet().toList();
    return subjects;
  }
}