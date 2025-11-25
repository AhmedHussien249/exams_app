import 'package:exams_app/core/theming/app_strings.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class BottomNavigationBarEntity {
  final IconData inActiveIcon, activeIcon;
  final String name;

  BottomNavigationBarEntity({
    required this.inActiveIcon,
    required this.activeIcon,
    required this.name,
  });
}

List<BottomNavigationBarEntity> get BottomNavigationBarItems => [
  BottomNavigationBarEntity(
    inActiveIcon: Icons.home,
    activeIcon: Icons.home,
    name: HomeStrings.explore,
  ),
  BottomNavigationBarEntity(
    inActiveIcon: Icons.assignment_outlined,
    activeIcon: Icons.assignment_outlined,
    name:  HomeStrings.result,
  ),
  BottomNavigationBarEntity(
    inActiveIcon: Icons.person_outline,
    activeIcon: Icons.person_outline,
    name: HomeStrings.profile,
  ),
];
