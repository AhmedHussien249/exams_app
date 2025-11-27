import 'package:exams_app/core/app_router/app_router.dart';
import 'package:exams_app/features/home/domain/entities/buttom_navigation_bar_entity.dart';
import 'package:exams_app/features/home/presentation/view/widgets/navigation_bar_item.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class CustomButtomNavigationBar extends StatefulWidget {
  const CustomButtomNavigationBar({super.key});

  @override
  State<CustomButtomNavigationBar> createState() =>
      _CustomButtomNavigationBarState();
}

int selectedIndex = 0;

class _CustomButtomNavigationBarState extends State<CustomButtomNavigationBar> {
  @override
  Widget build(BuildContext context) {
    return Container(
      height: 80,
      decoration: BoxDecoration(
        color: Color(0xffEDEFF3),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 10,
            offset: const Offset(0, -2),
          ),
        ],
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: BottomNavigationBarItems.asMap().entries.map((e) {
          var index = e.key;
          var entity = e.value;
          return Expanded(
            child: GestureDetector(
              onTap: () {
                setState(() {
                  selectedIndex = index;
                });
                // Navigate to edit profile screen when profile icon (index 2) is clicked
                if (index == 2) {
                  context.pushNamed(Routes.editProfileName);
                }
              },
              child: NavigationBarItem(
                isSelected: index == selectedIndex,
                buttomNavigationBarEntity: entity,
              ),
            ),
          );
        }).toList(),
      ),
    );
  }
}
