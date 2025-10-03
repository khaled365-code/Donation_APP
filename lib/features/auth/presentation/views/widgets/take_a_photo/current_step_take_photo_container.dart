


import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../../../core/utils/app_colors.dart';

class CurrentStepTakePhotoContainer extends StatelessWidget {
  const CurrentStepTakePhotoContainer({
    super.key,this.containerColor
  });
  
  final Color? containerColor;
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsetsDirectional.only(end: 12.w),
      child: Container(
        height: 2,
        decoration: ShapeDecoration(
          shape:RoundedRectangleBorder(),
          color: containerColor??AppColors.primaryColor,
        ),
      ),
    );
  }
}