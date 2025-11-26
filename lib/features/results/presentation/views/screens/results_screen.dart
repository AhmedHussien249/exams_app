import 'package:exams_app/core/helpers/spacing.dart';
import 'package:exams_app/core/theming/colors_manger.dart';
import 'package:exams_app/core/theming/styles.dart';
import 'package:exams_app/features/results/presentation/views/widgets/result_card_item.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class ResultsScreen extends StatelessWidget {
  const ResultsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: ColorsManager.textWhite,
      appBar: AppBar(
        title: Text('Results', style: TextStyles.font20Black),
        backgroundColor: ColorsManager.textWhite,
        elevation: 0,
        centerTitle: true,
      ),
      body: Padding(
        padding: EdgeInsets.all(16.w),
        child: ListView.separated(
          itemCount: 3,
          separatorBuilder: (context, index) => verticalSpace(16),
          itemBuilder: (context, index) {
            return const ResultCardItem();
          },
        ),
      ),
    );
  }
}
