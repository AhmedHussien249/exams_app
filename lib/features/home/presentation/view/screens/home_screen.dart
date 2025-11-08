import 'package:exams_app/core/theming/colors_manger.dart';
import 'package:exams_app/features/home/presentation/view/widgets/custom_bottum_navigation_bar.dart';
import 'package:exams_app/features/home/presentation/view/widgets/home_screen_body.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: ColorsManager.textWhite,
      bottomNavigationBar: CustomButtomNavigationBar(),
      body: HomeScreenBody(),
    );
  }
}