import 'package:exams_app/features/home/domain/entities/buttom_navigation_bar_entity.dart';
import 'package:exams_app/features/home/presentation/views/widgets/active_item_buttom_navigation_bar.dart';
import 'package:exams_app/features/home/presentation/views/widgets/inactive_item_buttom_navigation_bar.dart';
import 'package:flutter/material.dart';

class NavigationBarItem extends StatelessWidget {
  const NavigationBarItem({
    super.key,
    required this.isSelected,
    required this.buttomNavigationBarEntity,
  });
  final bool isSelected;
  final BottomNavigationBarEntity buttomNavigationBarEntity;

  @override
  Widget build(BuildContext context) {
    return isSelected
        ? ActiveItem(
            icon: buttomNavigationBarEntity.activeIcon,
            name: buttomNavigationBarEntity.name,
            onTap: () {},
          )
        : InActiveItem(
            icon: buttomNavigationBarEntity.inActiveIcon,
            name: buttomNavigationBarEntity.name,
          );
  }
}
