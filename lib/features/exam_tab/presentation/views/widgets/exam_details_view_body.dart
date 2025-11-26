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
      child: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 16.h),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              verticalSpace(20.h),

              /// Back button
              CustomAppBarr(
                onBackPressed: () {
                  GoRouter.of(context).pushReplacementNamed(Routes.examTapName);
                },
              ),

              verticalSpace(24.h),

              /// Exam Header Row
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Row(
                    children: [
                      SizedBox(
                        width: 42.w,
                        height: 47.h,
                        child: Image.asset(Assets.examTabImage),
                      ),
                      horizontalSpace(10.w),
                      Text(
                        exam.title,
                        style: TextStyles.font20Black.copyWith(
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ],
                  ),

                  Text(
                    "${exam.duration} ${AppStrings.minutes}",
                    style: TextStyles.font12GrayDark.copyWith(
                      color: ColorsManager.mainBlue,
                      fontSize: 13.sp,
                    ),
                  ),
                ],
              ),

              verticalSpace(8.h),

              /// Exam Basic Info
              Row(
                children: [
                  Text(
                    exam.title,
                    style: TextStyles.font18Black,
                  ),
                  horizontalSpace(6.w),
                  const CustomVerticalDivider(),
                  horizontalSpace(6.w),
                  Text(
                    "${exam.numberOfQuestions} ${AppStrings.question}",
                    style: TextStyles.font16Black.copyWith(
                      color: ColorsManager.textGrayLight,
                    ),
                  ),
                ],
              ),

              const CustomHorizontalDivider(),

              verticalSpace(40.h),

              /// Instructions title
              Text(AppStrings.instructions, style: TextStyles.font18Black),

              /// Instructions List
              SizedBox(
                height: 200.h,
                width: double.infinity,
                child: DetailsListViewBuilder(),
              ),

              verticalSpace(40.h),

              /// Start Exam Button
              AppTextButton(
                buttonText: AppStrings.start,
                textStyle:
                    TextStyles.font16Black.copyWith(color: Colors.white),
                onPressed: () {
                  context.pushNamed(Routes.questionName, extra: exam.id);
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}
