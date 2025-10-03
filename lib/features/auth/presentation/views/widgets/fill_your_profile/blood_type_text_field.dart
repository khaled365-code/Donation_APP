


import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../../../core/utils/app_colors.dart';

class BloodTypeFillProfileField extends StatelessWidget {
  const BloodTypeFillProfileField({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: ShapeDecoration(shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(10.r),
          side: BorderSide(
              color: AppColors.cC2C2C2
          )
      ),),
      child:  DropdownButton(
          isExpanded: true,
          padding: EdgeInsetsDirectional.only(start: 16.w,end: 11.w),
          underline: SizedBox.shrink(),
          items: [DropdownMenuItem(
              child: Text('data'))], onChanged: (value){}),
    );
  }
}
