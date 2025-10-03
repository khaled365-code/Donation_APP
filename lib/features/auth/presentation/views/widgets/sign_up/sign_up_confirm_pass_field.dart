


import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import '../../../../../../core/utils/app_assets.dart';
import '../../../../../../core/widgets/custom_outlined_text_field_widget.dart';

class SignupConfirmPasswordTextField extends StatelessWidget {
  const SignupConfirmPasswordTextField({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return CustomOutlinedTextField(
        suffix: SizedBox(
            width: 20.w,
            child: Center(child: SvgPicture.asset(ImageConstants.passwordVisibleIcon))),
        contentPadding: EdgeInsetsDirectional.only(top: 11.h,bottom: 12.h,start: 15.w,end: 14.w),
        hintText: 'Confirm Password',
        controller: TextEditingController(),
        keyBoardType: TextInputType.emailAddress);
  }
}