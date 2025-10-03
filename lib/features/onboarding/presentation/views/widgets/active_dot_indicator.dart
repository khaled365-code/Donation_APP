


import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../../core/utils/app_colors.dart';

class ActiveDotIndicator extends StatelessWidget {
  const ActiveDotIndicator({super.key});

  @override
  Widget build(BuildContext context) {
    return AnimatedContainer(
      duration: const Duration(microseconds: 7000),
      child: Container(
        width: 19.w,
        height: 12.h,
        decoration: ShapeDecoration(
          color: AppColors.primaryColor,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(49.r)
            ),),
      ),
    );
  }
}
