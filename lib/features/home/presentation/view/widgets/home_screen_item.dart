import 'package:exams_app/core/theming/colors_manger.dart';
import 'package:exams_app/features/home/presentation/view/widgets/row_item.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class HomeScreenItem extends StatelessWidget {
  const HomeScreenItem({super.key});

  @override
  Widget build(BuildContext context) {
    return Card(
      
    elevation: 4,
    color: ColorsManager.textWhite,
    shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(10.r),
    ),
    child: SizedBox(
        height: 100.h, // Appropriate height for a setting item
        width: double.infinity, // Example width, could be expanded (double.infinity)
        child: InkWell(
          onTap: () {
            // Handle the tap event, e.g., navigate to language settings screen
            debugPrint('Language setting tapped!');
          },
      
    
      child: RowItems(),
      )
    )
    );
  }
}