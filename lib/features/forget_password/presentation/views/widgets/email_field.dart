import 'package:exams_app/core/form_validator/form_validators.dart';
import 'package:exams_app/core/widgets/app_text_form.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class EmailField extends StatelessWidget {
   const EmailField ({super.key, required this.controller, required this.textHint, required this.textLabel, required this.validator});
  final TextEditingController controller ;
  final String textHint;
  final String textLabel;
  final dynamic Function(String?) validator;

  @override
  Widget build(BuildContext context) {
    return AppTextFormField(
                  hintText: textHint,
                  labelText:textLabel,
                  contentPadding: EdgeInsets.symmetric(
                    horizontal: 18.w,
                    vertical: 18.h,
                  ),
                  controller: controller,
                  validator: FormValidators.validateEmail,
                );
  }
}
