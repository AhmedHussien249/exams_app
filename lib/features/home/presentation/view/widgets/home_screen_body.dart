import 'package:exams_app/features/home/presentation/view/screens/exploer_screen.dart';
import 'package:exams_app/features/home/presentation/view/screens/profile_screen.dart';
import 'package:exams_app/features/home/presentation/view/screens/resulte_screen.dart';
import 'package:exams_app/features/home/presentation/view/widgets/custom_bottom_navbar.dart';
import 'package:flutter/material.dart';

class HomeScreenBody extends StatefulWidget {
  const HomeScreenBody({Key? key}) : super(key: key);

  @override
  State<HomeScreenBody> createState() => _HomeScreenBodyState();
}

class _HomeScreenBodyState extends State<HomeScreenBody> {
  int _currentIndex = 0;

  final List<Widget> _screens = [
    const ExploreScreen(),
    const ResultScreen(),
    const ProfileScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: IndexedStack(
        index: _currentIndex,
        children: _screens,
      ),
      bottomNavigationBar: CustomBottomNavBar(
        currentIndex: _currentIndex,
        onTap: (index) {
          setState(() {
            _currentIndex = index;
          });
        },
      ),
    );
  }
}