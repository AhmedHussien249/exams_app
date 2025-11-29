import 'package:exams_app/config/di/di.dart';
import 'package:exams_app/core/theming/app_strings.dart';
import 'package:exams_app/core/theming/colors_manger.dart';
import 'package:exams_app/features/home/presentation/view/widgets/custom_buttom_navigation_bar.dart';
import 'package:exams_app/features/home/presentation/view/widgets/home_screen_body.dart';
import 'package:exams_app/features/home/presentation/view_model/home_events.dart';
import 'package:exams_app/features/home/presentation/view_model/home_view_model.dart';
import 'package:exams_app/features/results/presentation/views/screens/results_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _currentIndex = 0;

  final List<Widget> _screens = [
    BlocProvider(
      create: (context) =>
          getIt<HomeViewModel>()..doIntent(GetAllSubjectsEvent()),
      child: const HomeScreenBody(),
    ),
    const ResultsScreen(),
    const Scaffold(body: Center(child: Text(AppStrings.profileScreen))),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: ColorsManager.textWhite,
      bottomNavigationBar: CustomButtomNavigationBar(
        selectedIndex: _currentIndex,
        onTap: (index) {
          setState(() {
            _currentIndex = index;
          });
        },
      ),
      body: _screens[_currentIndex],
    );
  }
}
