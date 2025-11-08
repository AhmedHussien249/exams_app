import 'package:exams_app/core/helpers/spacing.dart';
import 'package:exams_app/features/home/presentation/view/widgets/browes_by_subject_text.dart';
import 'package:exams_app/features/home/presentation/view/widgets/custom_search.dart';
import 'package:exams_app/features/home/presentation/view/widgets/list_view_items_builder.dart';
import 'package:exams_app/features/home/presentation/view/widgets/logo_text.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';

class HomeScreenBody extends StatelessWidget {
  const HomeScreenBody({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            verticalSpace(8),
            const LogoText(),
            verticalSpace(16),
            CustomSearch(),
            verticalSpace(40),
            const TextBrowseBySubject(),
            verticalSpace(20),
          Expanded(child: ListViewItemsBuilder()),
          ],
        ),
      ),
    );
  }
}








