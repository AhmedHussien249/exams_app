import 'package:exams_app/core/helpers/spacing.dart';
import 'package:exams_app/core/theming/styles.dart';
import 'package:exams_app/features/subject_tab/presentation/view_model/exams_states.dart';
import 'package:exams_app/features/subject_tab/presentation/view_model/exams_view_model.dart';
import 'package:exams_app/features/subject_tab/presentation/views/widgets/exam_card_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class ExamListScreen extends StatelessWidget {
  final String subjectName;

  const ExamListScreen({
    super.key,
    required this.subjectName,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 16.w),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              verticalSpace(20.h),
              
              // زر الرجوع والعنوان
              Row(
                children: [
                  IconButton(
                    onPressed: () {
                      Navigator.pop(context);
                    },
                    icon: Icon(Icons.arrow_back),
                  ),
                  horizontalSpace(8.w),
                  Text(
                    subjectName,
                    style: TextStyles.font20Black,
                  ),
                ],
              ),
              
              verticalSpace(24.h),
              
              // لستة الامتحانات من الـ API
              Expanded(
                child: BlocBuilder<ExamsCubit, ExamsStates>(
                  builder: (context, state) {
                    final loadExamsBySubjectState = state.loadExamsBySubjectState;
                    
                    // نفس الـ pattern بالظبط
                    if (loadExamsBySubjectState != null && 
                        !(loadExamsBySubjectState.isLoading ?? false) &&
                        loadExamsBySubjectState.data != null &&
                        loadExamsBySubjectState.data!.isNotEmpty) {
                      
                      final exams = loadExamsBySubjectState.data!;
                      
                      return ListView.builder(
                        itemCount: exams.length,
                        itemBuilder: (context, index) {
                          final exam = exams[index];
                          return Padding(
                            padding: EdgeInsets.only(bottom: 12.h),
                            child: ExamCardWidget(
                              exam: exam,
                              showSubject: index == 0, // أول exam فقط يظهر اسم المادة
                              onTap: () {
                                // الانتقال لشاشة التعليمات
                                // Navigator.push(...)
                              },
                            ),
                          );
                        },
                      );
                    } else if (loadExamsBySubjectState != null &&
                        loadExamsBySubjectState.errorMessage != null &&
                        loadExamsBySubjectState.errorMessage!.isNotEmpty &&
                        !(loadExamsBySubjectState.isLoading ?? false)) {
                      return Center(
                        child: Text(
                          loadExamsBySubjectState.errorMessage!,
                          style: TextStyle(color: Colors.red),
                        ),
                      );
                    } else {
                      return Center(child: CircularProgressIndicator());
                    }
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}