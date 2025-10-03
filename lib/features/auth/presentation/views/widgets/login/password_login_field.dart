


import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import '../../../../../../core/utils/app_assets.dart';
import '../../../../../../core/widgets/custom_outlined_text_field_widget.dart';

class LoginPasswordField extends StatelessWidget {
  const LoginPasswordField({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return CustomOutlinedTextField(
      contentPadding: EdgeInsetsDirectional.symmetric(vertical: 12,horizontal: 22),
      controller: TextEditingController(),
      keyBoardType: TextInputType.emailAddress,
      hintText: 'Password',
      suffix: SizedBox(
          width: 20,
          child: Center(child: Padding(
            padding:  EdgeInsetsDirectional.only(end: 19.w),
            child: SvgPicture.asset(ImageConstants.passwordVisibleIcon),
          ))),
    );
  }
}
