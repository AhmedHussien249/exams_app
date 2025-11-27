import 'package:exams_app/core/helpers/spacing.dart';
import 'package:exams_app/core/theming/app_strings.dart';
import 'package:exams_app/core/theming/colors_manger.dart';
import 'package:exams_app/core/theming/styles.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class QuestionsAppBar extends StatelessWidget implements PreferredSizeWidget {
  final String timerText;
  final int timeLeftInSeconds;
  static const int _timerThreshold = 900;

  const QuestionsAppBar({
    super.key,
    required this.timerText,
    required this.timeLeftInSeconds,
  });

  @override
  Widget build(BuildContext context) {
    final timerColor = timeLeftInSeconds <= _timerThreshold
        ? ColorsManager.red
        : ColorsManager.green;

    return AppBar(
      backgroundColor: Colors.white,
      elevation: 0,
      leading: IconButton(
        icon: Icon(
          Icons.arrow_back_ios,
          color: ColorsManager.textBlack,
          size: 20,
        ),
        onPressed: () => context.pop(),
      ),
      title: Text(AppStrings.exams, style: TextStyles.font20Black(context)),
      centerTitle: true,
      actions: [
        Padding(
          padding: const EdgeInsets.only(right: 24),
          child: Row(
            children: [
              Icon(Icons.timer_outlined, color: timerColor, size: 24),
              horizontalSpace(context, 4),
              Text(
                timerText,
                style: TextStyles.font18Black(
                  context,
                ).copyWith(color: timerColor),
              ),
            ],
          ),
        ),
      ],
    );
  }

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);
}
