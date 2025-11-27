import 'package:exams_app/core/theming/app_strings.dart';
import 'package:exams_app/core/theming/styles.dart';
import 'package:exams_app/core/widgets/app_text_form.dart';
import 'package:flutter/material.dart';

class CustomSearch extends StatelessWidget {
  const CustomSearch({super.key});

  @override
  Widget build(BuildContext context) {
    return AppTextFormField(
      hintText: AppStrings.search,
      hintStyle: TextStyles.font14GrayLight(context),
      validator: (data) {},
      prefixIcon: const Padding(
        padding: EdgeInsets.only(left: 16),
        child: Icon(Icons.search, size: 20),
      ),
      borderRadius: BorderRadius.circular(20),
      contentPadding: const EdgeInsets.all(16),
    );
  }
}
