import 'package:exams_app/core/theming/colors_manger.dart';
import 'package:flutter/material.dart';
import 'package:pinput/pinput.dart';

class BuildPinPut extends StatelessWidget {
  const BuildPinPut({super.key});

  @override
  Widget build(BuildContext context) {
     return Pinput(
    length: 4,
    onCompleted: (pin) => print(pin),
    separatorBuilder: (index) => const SizedBox(width: 30),
    defaultPinTheme: PinTheme(
      width: 74,
      height: 68,
      textStyle: const TextStyle(
        fontSize: 20,
        fontWeight: FontWeight.w600,
      ),
      decoration: BoxDecoration(
        color: ColorsManager.pintPutColor,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.transparent),
      ),
    ),
  );
  }
}