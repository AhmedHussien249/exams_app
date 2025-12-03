import 'package:exams_app/features/home/domain/entities/subject_entity.dart';
import 'package:exams_app/features/home/presentation/views/widgets/home_screen_item.dart';
import 'package:flutter/material.dart';

class ListViewItemsBuilder extends StatelessWidget {
  const ListViewItemsBuilder({super.key, required this.subjects});
  final List<SubjectEntity> subjects;
  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      itemCount: subjects.length,
      itemBuilder: (context, index) {
        return Padding(
          padding: const EdgeInsets.only(bottom: 16),
          child: HomeScreenItem(
            imagePath: subjects[index].icon,
            title: subjects[index].name,
          ),
        );
      },
    );
  }
}
