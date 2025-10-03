

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../../../core/widgets/custom_outlined_text_field_widget.dart';

class SignupEmailTextField extends StatelessWidget {
  const SignupEmailTextField({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return CustomOutlinedTextField(
        contentPadding: EdgeInsetsDirectional.only(top: 11.h,bottom: 12.h,start: 15.w),
        hintText: 'Email Address',
        controller: TextEditingController(),
        keyBoardType: TextInputType.emailAddress);
  }
}