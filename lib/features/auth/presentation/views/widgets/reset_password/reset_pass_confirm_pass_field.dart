


import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../../../core/widgets/custom_outlined_text_field_widget.dart';

class ConfirmPassResetPasswordField extends StatelessWidget {
  const ConfirmPassResetPasswordField({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return CustomOutlinedTextField(
        contentPadding: EdgeInsetsDirectional.only(start: 20.w,top: 12.h,bottom: 12.h),
        hintText: 'Confirm Password',
        controller: TextEditingController(),
        keyBoardType: TextInputType.visiblePassword);
  }
}
