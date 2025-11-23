import 'package:exams_app/core/helpers/spacing.dart';
import 'package:exams_app/core/theming/colors_manger.dart';
import 'package:exams_app/core/theming/styles.dart';
import 'package:exams_app/features/subject_tab/domain/entities/exam_entity.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class ExamInstructionsScreen extends StatelessWidget {
  final ExamEntity exam;

  const ExamInstructionsScreen({
    super.key,
    required this.exam,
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
              
              // زر الرجوع
              IconButton(
                onPressed: () {
                  Navigator.pop(context);
                },
                icon: Icon(Icons.arrow_back),
              ),
              
              verticalSpace(24.h),
              
              // عنوان الشاشة
              Text(
                "Start exam",
                style: TextStyles.font20Black,
              ),
              
              verticalSpace(32.h),
              
              // معلومات الامتحان
              Text(
                exam.subject ?? "Languages",
                style: TextStyles.font18Black,
              ),
              
              verticalSpace(16.h),
              
              // تفاصيل الامتحان
              Row(
                children: [
                  Text(
                    "High level: ${exam.numberOfQuestions} Questions",
                    style: TextStyles.font16Black,
                  ),
                ],
              ),
              
              verticalSpace(32.h),
              
              // قسم التعليمات
              Text(
                "Instructions",
                style: TextStyles.font18Black,
              ),
              
              verticalSpace(16.h),
              
              // لستة التعليمات
              Expanded(
                child: ListView.builder(
                  itemCount: 4, // عدد التعليمات (يمكن جلبها من الـ API)
                  itemBuilder: (context, index) {
                    return Padding(
                      padding: EdgeInsets.only(bottom: 8.h),
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            "• ",
                            style: TextStyles.font14GrayLight,
                          ),
                          Expanded(
                            child: Text(
                              _getInstructionText(index),
                              style: TextStyles.font14GrayLight,
                            ),
                          ),
                        ],
                      ),
                    );
                  },
                ),
              ),
              
              verticalSpace(32.h),
              
              // زر البدء
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: () {
                    // بدء الامتحان - الانتقال لشاشة الأسئلة
                    // Navigator.push(context, MaterialPageRoute(
                    //   builder: (context) => QuestionsScreen(exam: exam),
                    // ));
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: ColorsManager.mainBlue,
                    padding: EdgeInsets.symmetric(vertical: 16.h),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8.r),
                    ),
                  ),
                  child: Text(
                    "Start",
                    style: TextStyles.font16White,
                  ),
                ),
              ),
              
              verticalSpace(20.h),
            ],
          ),
        ),
      ),
    );
  }

  // دالة مساعدة للحصول على نص التعليمات
  String _getInstructionText(int index) {
    final instructions = [
      "Lorem ipsum dolor sit amet consectetur.",
      "Lorem ipsum dolor sit amet consectetur.",
      "Lorem ipsum dolor sit amet consectetur.", 
      "Lorem ipsum dolor sit amet consectetur.",
    ];
    return instructions[index];
  }
}