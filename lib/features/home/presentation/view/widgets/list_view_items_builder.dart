import 'package:exams_app/features/home/domain/entities/subject_entity.dart';
import 'package:exams_app/features/home/presentation/view/widgets/home_screen_item.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class ListViewItemsBuilder extends StatelessWidget {
  const ListViewItemsBuilder({super.key, required this.subjects});
  final List<SubjectEntity> subjects;
  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      itemCount: subjects.length,
      itemBuilder: (context, index) {
        return Padding(
          padding: EdgeInsets.only(bottom: 16.h),
          child: HomeScreenItem(
            imagePath: subjects[index].icone,
            title:subjects[index].name,
          ),
        );
      },
    );
  }
}
