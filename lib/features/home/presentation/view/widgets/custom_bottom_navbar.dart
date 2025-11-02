import 'package:exams_app/core/theming/app_strings.dart';
import 'package:exams_app/features/home/presentation/view/widgets/nav_item.dart';
import 'package:flutter/material.dart';

class CustomBottomNavBar extends StatelessWidget {
  final int currentIndex;
  final ValueChanged<int> onTap;

  const CustomBottomNavBar({
    Key? key,
    required this.currentIndex,
    required this.onTap,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 70,
      decoration: BoxDecoration(
        color: Colors.white,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 10,
            offset: const Offset(0, -2),
          ),
        ],
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          NavItem(
            icon: Icons.explore_outlined,
            activeIcon: Icons.explore,
            label:NavStrings.explore,
            isActive: currentIndex == 0,
            onTap: () => onTap(0),
          ),
          NavItem(
            icon: Icons.assignment_outlined,
            activeIcon: Icons.assignment,
            label: NavStrings.result,
            isActive: currentIndex == 1,
            onTap: () => onTap(1),
          ),
          NavItem(
            icon: Icons.person_outline,
            activeIcon: Icons.person,
            label: NavStrings.profile,
            isActive: currentIndex == 2,
            onTap: () => onTap(2),
          ),
        ],
      ),
    );
  }
}
