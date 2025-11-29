import 'package:exams_app/core/app_router/app_router.dart';
import 'package:exams_app/core/helpers/spacing.dart';
import 'package:exams_app/core/theming/app_strings.dart';
import 'package:exams_app/core/theming/assets.dart';
import 'package:exams_app/core/theming/colors_manger.dart';
import 'package:exams_app/core/theming/styles.dart';
import 'package:exams_app/core/widgets/app_text_button.dart';
import 'package:exams_app/features/exam_tab/domain/entities/exam_entity.dart';
import 'package:exams_app/features/exam_tab/presentation/views/widgets/custom_app_bar.dart';
import 'package:exams_app/features/exam_tab/presentation/views/widgets/custom_horizontal_divider.dart';
import 'package:exams_app/features/exam_tab/presentation/views/widgets/custom_vertical_divider.dart';
import 'package:exams_app/features/exam_tab/presentation/views/widgets/text_details_list_view.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';

class ExamDetailsViewBody extends StatelessWidget {
  final ExamEntity exam;

  const ExamDetailsViewBody({super.key, required this.exam});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 600),
          child: SingleChildScrollView(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  verticalSpace(context, 20),

                  /// Back button
                  CustomAppBarr(
                    onBackPressed: () {
                      context.pushReplacementNamed(Routes.examTapName);
                    },
                  ),

                  verticalSpace(context, 24),

                  /// Exam Header Row
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Row(
                        children: [
                          SizedBox(
                            width: 42,
                            height: 47,
                            child: Image.asset(Assets.examTabImage),
                          ),
                          horizontalSpace(context, 10),
                          Text(
                            exam.title,
                            style: TextStyles.font20Black(
                              context,
                            ).copyWith(fontWeight: FontWeight.w600),
                          ),
                        ],
                      ),

                      Text(
                        "${exam.duration} ${AppStrings.minutes}",
                        style: TextStyles.font12GrayDark(context).copyWith(
                          color: ColorsManager.mainBlue,
                          fontSize: 13.sp,
                        ),
                      ),
                    ],
                  ),

                  verticalSpace(context, 8),

                  /// Exam Basic Info
                  Row(
                    children: [
                      Text(exam.title, style: TextStyles.font18Black(context)),
                      horizontalSpace(context, 6),
                      const CustomVerticalDivider(),
                      horizontalSpace(context, 6),
                      Text(
                        "${exam.numberOfQuestions} ${AppStrings.question}",
                        style: TextStyles.font16Black(
                          context,
                        ).copyWith(color: ColorsManager.textGrayLight),
                      ),
                    ],
                  ),

                  const CustomHorizontalDivider(),

                  verticalSpace(context, 40),

                  /// Instructions title
                  Text(
                    AppStrings.instructions,
                    style: TextStyles.font18Black(context),
                  ),

                  /// Instructions List
                  SizedBox(
                    height: 200,
                    width: double.infinity,
                    child: DetailsListViewBuilder(),
                  ),

                  verticalSpace(context, 40),

                  /// Start Exam Button
                  AppTextButton(
                    buttonText: AppStrings.start,
                    textStyle: TextStyles.font16Black(
                      context,
                    ).copyWith(color: Colors.white),
                    onPressed: () {
                      context.pushNamed(Routes.questionName, extra: exam.id);
                    },
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
