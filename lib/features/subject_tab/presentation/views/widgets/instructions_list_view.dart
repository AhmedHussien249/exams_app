
import 'package:exams_app/core/theming/styles.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class InstructionsListView extends StatelessWidget {
  final List<String> instructions;

  const InstructionsListView({
    super.key,
    required this.instructions,
  });

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      shrinkWrap: true,
      physics: NeverScrollableScrollPhysics(),
      itemCount: instructions.length,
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
                  instructions[index],
                  style: TextStyles.font14GrayLight,
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}