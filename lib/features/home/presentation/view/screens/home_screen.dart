import 'package:exams_app/core/theming/colors_manger.dart';
import 'package:exams_app/features/home/presentation/view/widgets/home_screen_body.dart';
import 'package:flutter/material.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: ColorsManager.textWhite,
      body: HomeScreenBody(),
    );
  }
}
