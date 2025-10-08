


import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:pinput/pinput.dart';

import '../../../../../core/utils/app_colors.dart';

class OtpContainersWidget extends StatefulWidget {
  const OtpContainersWidget({super.key});

  @override
  State<OtpContainersWidget> createState() => _OtpContainersWidgetState();
}

class _OtpContainersWidgetState extends State<OtpContainersWidget> {

  final defaultPinTheme = PinTheme(
    margin: EdgeInsetsDirectional.only(end: 8.w),
    width: 56,
    height: 56,
    textStyle: TextStyle(fontSize: 20, color: Color.fromRGBO(30, 60, 87, 1), fontWeight: FontWeight.w600),
    decoration: BoxDecoration(
      color: AppColors.cE8E8E8,
      border: Border.all(color: Colors.transparent),
      borderRadius: BorderRadius.circular(12.r),
    ),
  );

  final focusedPinTheme = PinTheme(
    margin: EdgeInsetsDirectional.only(end: 8.w),
    width: 60,
    height: 60,
    textStyle: TextStyle(fontSize: 20, color: Color.fromRGBO(30, 60, 87, 1), fontWeight: FontWeight.w600),
    decoration: BoxDecoration(
      color: AppColors.cE8E8E8,
      border: Border.all(
           width: 3,
          color: AppColors.c040404),
      borderRadius: BorderRadius.circular(12.r),
    ),
  );
   final submittedPinTheme = PinTheme(
     margin: EdgeInsetsDirectional.only(end: 8.w),
     width: 56,
     height: 56,
     textStyle: TextStyle(fontSize: 20, color: Color.fromRGBO(30, 60, 87, 1), fontWeight: FontWeight.w600),
     decoration: BoxDecoration(
       color: Color.fromRGBO(234, 239, 243, 1),
       border: Border.all(color: Colors.transparent),
       borderRadius: BorderRadius.circular(12.r),
     ),
  );
  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Pinput(
          defaultPinTheme: defaultPinTheme,
          focusedPinTheme: focusedPinTheme,
          submittedPinTheme: submittedPinTheme,
          validator: (s) {
           return null;
          },
          pinputAutovalidateMode: PinputAutovalidateMode.onSubmit,
          showCursor: true,
          onCompleted: (pin) => debugPrint(pin),
        ),
      ],
    );
  }
}
