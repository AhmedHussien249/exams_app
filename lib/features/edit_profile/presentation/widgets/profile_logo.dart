import 'package:exams_app/core/theming/assets.dart';
import 'package:flutter/material.dart';

class ProfileLogo extends StatelessWidget {
  const ProfileLogo({super.key});

  @override
  Widget build(BuildContext context) {
    return Image.asset(Assets.profileLogo);
  }
}
