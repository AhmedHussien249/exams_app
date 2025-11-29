import 'package:exams_app/core/theming/app_strings.dart';
import 'package:flutter/material.dart';

class DetailsListViewBuilder extends StatelessWidget {
  const DetailsListViewBuilder({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      itemCount: 5,
      itemBuilder: (context, index) {
        return Text(AppStrings.textdetails);
      },
    );
  }
}
