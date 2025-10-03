



import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../../core/utils/app_colors.dart';

class InactiveDotIndicator extends StatelessWidget {
  const InactiveDotIndicator({super.key});

  @override
  Widget build(BuildContext context) {
    return AnimatedContainer(
      duration: const Duration(microseconds: 7000),
      child: Container(
        width: 12.w,
        height: 12.h,
        decoration: ShapeDecoration(
            color: AppColors.cD9D9D9,
            shape: OvalBorder()),
      ),
    );
  }
}
