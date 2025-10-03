

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';

import '../../../../../core/utils/app_assets.dart';

class AuthBackButton extends StatelessWidget {
  const AuthBackButton({super.key,this.onBackBtnPressed});


  final VoidCallback? onBackBtnPressed;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onBackBtnPressed?? ()
      {
        Navigator.pop(context);
      },
      child: Container(
        height: 40.h,
        width: 40.w,
        decoration: ShapeDecoration(
            color: Colors.white,
            shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(10.r)
            )),
        child: Center(child: SvgPicture.asset(ImageConstants.arrowBackIcon)),
      ),
    );
  }
}
