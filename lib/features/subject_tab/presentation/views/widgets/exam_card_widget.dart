import 'package:exams_app/core/helpers/spacing.dart';
import 'package:exams_app/core/theming/colors_manger.dart';
import 'package:exams_app/core/theming/styles.dart';
import 'package:exams_app/features/subject_tab/domain/entities/exam_entity.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class ExamCardWidget extends StatelessWidget {
  final ExamEntity exam;
  final bool showSubject;
  final VoidCallback? onTap;

  const ExamCardWidget({
    super.key,
    required this.exam,
    this.showSubject = false,
    this.onTap,
  });

  String _formatTime(DateTime date) {
    return '${date.hour}.${date.minute.toString().padLeft(2, '0')}';
  }

  DateTime _getFromTime() {
    return exam.date ?? DateTime.now();
  }

  DateTime _getToTime() {
    final fromTime = _getFromTime();
    return fromTime.add(Duration(minutes: exam.duration ?? 0));
  }

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 4,
      color: ColorsManager.textWhite,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12.r)),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(12.r),
        child: Padding(
          padding: EdgeInsets.all(16.w),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              if (showSubject) 
                Text(
                  exam.subject ?? 'No Subject',
                  style: TextStyles.font18Black,
                ),
              if (showSubject) verticalSpace(8.h),
              
              Text(
                '${exam.duration} Minutes | ${exam.numberOfQuestions} Questions | From: ${_formatTime(_getFromTime())} To: ${_formatTime(_getToTime())}',
                style: TextStyles.font14GrayLight,
              ),
            ],
          ),
        ),
      ),
    );
  }
}