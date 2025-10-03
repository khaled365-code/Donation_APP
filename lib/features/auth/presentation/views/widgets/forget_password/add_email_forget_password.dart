
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../../../core/widgets/custom_outlined_text_field_widget.dart';

class ForgetPassAddEmail extends StatelessWidget {
  const ForgetPassAddEmail({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return CustomOutlinedTextField(
        contentPadding: EdgeInsetsDirectional.only(top: 12.h,bottom: 12.h,start: 22.w),
        hintText: 'Email Address OR phone number',
        controller: TextEditingController(),
        keyBoardType: TextInputType.emailAddress);
  }
}