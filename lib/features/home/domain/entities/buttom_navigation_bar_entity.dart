import 'package:exams_app/core/theming/app_strings.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class ButtomNavigationBarEntity {
  final IconData inActiveIcon, activeIcon;
  final String name;

  ButtomNavigationBarEntity({
    required this.inActiveIcon,
    required this.activeIcon,
    required this.name,
  });
}

List<ButtomNavigationBarEntity> get ButtonNavigationBarItems => [
  ButtomNavigationBarEntity(
    inActiveIcon: Icons.home,
    activeIcon: Icons.home,
    name: HomeStrings.explore,
  ),
  ButtomNavigationBarEntity(
    inActiveIcon: Icons.assignment_outlined,
    activeIcon: Icons.assignment_outlined,
    name:  HomeStrings.result,
  ),
  ButtomNavigationBarEntity(
    inActiveIcon: Icons.person_outline,
    activeIcon: Icons.person_outline,
    name: HomeStrings.profile,
  ),
];
