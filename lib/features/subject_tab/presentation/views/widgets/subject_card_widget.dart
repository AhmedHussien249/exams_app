import 'package:exams_app/core/theming/colors_manger.dart';
import 'package:exams_app/core/theming/styles.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class SubjectCardWidget extends StatelessWidget {
  final String subjectName;
  final VoidCallback? onTap;

  const SubjectCardWidget({
    super.key,
    required this.subjectName,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 2,
      color: ColorsManager.textWhite,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8.r)),
      child: ListTile(
        title: Text(
          subjectName,
          style: TextStyles.font18Black,
        ),
        onTap: onTap,
      ),
    );
  }
}