import 'package:exams_app/core/helpers/spacing.dart';
import 'package:exams_app/core/theming/colors_manger.dart';
import 'package:exams_app/core/theming/styles.dart';
import 'package:flutter/material.dart';

class SingleChoiceOption extends StatelessWidget {
  final String optionText;
  final String optionKey;
  final int index;
  final String? selectedAnswerKey;
  final void Function(int) onAnswerSelected;

  const SingleChoiceOption({
    super.key,
    required this.optionText,
    required this.optionKey,
    required this.index,
    required this.selectedAnswerKey,
    required this.onAnswerSelected,
  });

  @override
  Widget build(BuildContext context) {
    final bool isSelected = selectedAnswerKey == optionKey;

    return GestureDetector(
      onTap: () => onAnswerSelected(index),
      child: Container(
        margin: const EdgeInsets.only(bottom: 16),
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
        decoration: BoxDecoration(
          color: isSelected
              ? ColorsManager.mainBlue.withValues(alpha: 0.1)
              : Colors.grey[100],
          borderRadius: BorderRadius.circular(12),
          border: Border.all(
            color: isSelected ? ColorsManager.mainBlue : Colors.transparent,
            width: 1.5,
          ),
        ),
        child: Row(
          children: [
            Radio<String>(
              value: optionKey,
              activeColor: ColorsManager.mainBlue,
              groupValue: selectedAnswerKey,
              onChanged: (value) {
                if (value != null) {
                  onAnswerSelected(index);
                }
              },
            ),
            horizontalSpace(context, 8),
            Expanded(
              child: Text(
                optionText,
                style: TextStyles.font14GrayLight(
                  context,
                ).copyWith(color: ColorsManager.textBlack),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
