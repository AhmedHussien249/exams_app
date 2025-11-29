import 'dart:developer';

import 'package:exams_app/core/helpers/spacing.dart';
import 'package:exams_app/core/theming/colors_manger.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:pinput/pinput.dart';

class BuildPinPut extends StatelessWidget {
  final TextEditingController controller;
  const BuildPinPut({super.key, required this.controller});

  @override
  Widget build(BuildContext context) {
    return Pinput(
      controller: controller,
      length: 6,
      onCompleted: (pin) => log(pin),
      separatorBuilder: (index) => horizontalSpace(context, 30),
      defaultPinTheme: PinTheme(
        width: 74,
        height: 68,
        textStyle: TextStyle(fontSize: 20.sp, fontWeight: FontWeight.w600),
        decoration: BoxDecoration(
          color: ColorsManager.pintPutColor,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: Colors.transparent),
        ),
      ),
    );
  }
}
