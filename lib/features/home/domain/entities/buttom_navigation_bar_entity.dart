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
    name: 'Exploer',
  ),
  ButtomNavigationBarEntity(
    inActiveIcon: Icons.assignment_outlined,
    activeIcon: Icons.assignment_outlined,
    name: 'Result',
  ),
  ButtomNavigationBarEntity(
    inActiveIcon: Icons.person_outline,
    activeIcon: Icons.person_outline,
    name: 'Profile',
  ),
];
