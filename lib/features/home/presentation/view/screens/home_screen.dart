import 'package:exams_app/config/di/di.dart';
import 'package:exams_app/core/theming/colors_manger.dart';
import 'package:exams_app/features/home/presentation/view/widgets/custom_buttom_navigation_bar.dart';
import 'package:exams_app/features/home/presentation/view/widgets/home_screen_body.dart';
import 'package:exams_app/features/home/presentation/view_model/home_events.dart';
import 'package:exams_app/features/home/presentation/view_model/home_view_model.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: ColorsManager.textWhite,
      bottomNavigationBar: CustomButtomNavigationBar(),
      body: BlocProvider(
        create: (context) =>
            getIt<HomeViewModel>()..doIntent(GetAllSubjectsEvent()),
        child: HomeScreenBody(),
      ),
    );
  }
}
