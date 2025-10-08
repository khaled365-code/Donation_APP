



import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../../../../../../core/utils/app_assets.dart';
import '../../../../../../core/utils/app_colors.dart';

class GenderFillProfileField extends StatelessWidget {
  const GenderFillProfileField({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: MediaQuery.sizeOf(context).width,
      height: 44.h,
      decoration: ShapeDecoration(
        color: Colors.transparent,
        shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(10.r),
            side: BorderSide(
                color: AppColors.cC2C2C2,
                width: 1.w
            )
        ),),
      child: DropdownButton(
          icon: SvgPicture.asset(ImageConstants.arrowDownIcon),
          isExpanded: true,
          padding: EdgeInsetsDirectional.only(start: 16.w,end: 11.w),
          underline: SizedBox.shrink(),
          items: [DropdownMenuItem(child: Text('Gender'))], onChanged: (value){}),
    );
  }
}
