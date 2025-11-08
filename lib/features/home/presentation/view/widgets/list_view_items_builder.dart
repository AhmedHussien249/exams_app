import 'package:exams_app/features/home/presentation/view/widgets/home_screen_item.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class ListViewItemsBuilder extends StatelessWidget {
  const ListViewItemsBuilder({super.key});

  @override
  Widget build(BuildContext context) {
    
    return ListView.builder(
      itemCount: 4,
      itemBuilder: (context,index)
    {
      return Padding(
        padding:  EdgeInsets.only(bottom: 16.h),
        child: HomeScreenItem(),
      );
    });
  }
}