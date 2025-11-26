import 'package:exams_app/core/helpers/spacing.dart';
import 'package:exams_app/core/theming/colors_manger.dart';
import 'package:exams_app/core/theming/styles.dart';
import 'package:exams_app/features/results/presentation/views/widgets/question_result_card.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';

class ResultDetailsScreen extends StatelessWidget {
  const ResultDetailsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBodyBehindAppBar: true,
      backgroundColor: ColorsManager.textWhite,
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(
            Icons.arrow_back_ios,
            color: ColorsManager.textBlack,
          ),
          onPressed: () => context.pop(),
        ),
        title: Text('Answers', style: TextStyles.font20Black),
        backgroundColor: ColorsManager.textWhite,
        elevation: 0,
        centerTitle: true,
        surfaceTintColor: ColorsManager.textWhite,
      ),
      body: Padding(
        padding: EdgeInsets.all(16.w),
        child: ListView.separated(
          itemCount: 4,
          separatorBuilder: (context, index) => verticalSpace(24),
          itemBuilder: (context, index) {
            return const QuestionResultCard();
          },
        ),
      ),
    );
  }
}
