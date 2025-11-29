import 'package:exams_app/core/theming/colors_manger.dart';
import 'package:exams_app/core/theming/styles.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class AppTextFormField extends StatelessWidget {
  final EdgeInsetsGeometry? contentPadding;
  final InputBorder? focusedBorder;
  final InputBorder? enabledBorder;
  final TextStyle? inputTextStyle;
  final TextStyle? hintStyle;
  final String hintText;
  final bool? isObscureText;
  final Widget? suffixIcon;
  final Widget? prefixIcon;
  final Color? backgroundColor;
  final TextEditingController? controller;
  final Function(String?) validator;
  final String? labelText;
  final BorderRadius? borderRadius;
  final AutovalidateMode? autovalidateMode;

  const AppTextFormField({
    super.key,
    this.contentPadding,
    this.focusedBorder,
    this.enabledBorder,
    this.inputTextStyle,
    this.hintStyle,
    required this.hintText,
    this.isObscureText,
    this.suffixIcon,
    this.backgroundColor,
    this.controller,
    required this.validator,
    this.labelText,
    this.prefixIcon,
    this.borderRadius,
    this.autovalidateMode = AutovalidateMode.disabled,
  });

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      controller: controller,
      decoration: InputDecoration(
        errorMaxLines: 5,
        isDense: true,
        contentPadding:
            contentPadding ??
            const EdgeInsets.symmetric(horizontal: 20, vertical: 14),

        labelText: labelText,
        labelStyle: TextStyles.font12GrayDark(context),
        floatingLabelBehavior: FloatingLabelBehavior.always,

        focusedBorder:
            focusedBorder ??
            OutlineInputBorder(
              borderSide: const BorderSide(
                color: ColorsManager.mainBlue,
                width: 1.3,
              ),
            ),

        enabledBorder:
            enabledBorder ??
            OutlineInputBorder(
              borderSide: const BorderSide(
                color: ColorsManager.textGrayLight,
                width: 1.3,
              ),
            ),

        errorBorder: const OutlineInputBorder(
          borderSide: BorderSide(color: Colors.red, width: 1.3),
        ),

        focusedErrorBorder: const OutlineInputBorder(
          borderSide: BorderSide(color: Colors.red, width: 1.3),
        ),

        hintStyle: hintStyle ?? TextStyles.font14GrayLight(context),
        hintText: hintText,
        suffixIcon: suffixIcon,
        prefixIcon: prefixIcon,
        prefixIconColor: ColorsManager.textGrayLight,
        fillColor: backgroundColor ?? ColorsManager.textWhite,
        filled: true,
      ),
      obscureText: isObscureText ?? false,
      style:
          inputTextStyle ??
          TextStyles.font16Black(context).copyWith(fontSize: 14.sp),
      validator: (value) {
        return validator(value);
      },
      autovalidateMode: autovalidateMode,
    );
  }
}
