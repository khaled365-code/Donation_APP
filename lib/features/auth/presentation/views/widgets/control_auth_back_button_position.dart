

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class ControlAuthBackButtonPosition extends StatelessWidget {
  const ControlAuthBackButtonPosition({super.key,required this.child});

  final Widget child;
  @override
  Widget build(BuildContext context) {
    return PositionedDirectional(
      top: 20.h,
        start: 16.w,
        child: child);
  }
}
