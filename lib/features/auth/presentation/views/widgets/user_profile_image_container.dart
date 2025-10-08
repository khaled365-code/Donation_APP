



import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';

import '../../../../../core/utils/app_assets.dart';
import '../../../../../core/utils/app_colors.dart';

class UserProfileImageContainer extends StatelessWidget {
  const UserProfileImageContainer({super.key});

  @override
  Widget build(BuildContext context) {
    return Stack(
      children:
      [
        Container(
          width: 88.w,
          height: 88.h,
          decoration: ShapeDecoration(
            image: DecorationImage(image: AssetImage(ImageConstants.userProfileImage),fit: BoxFit.cover),
              shape: OvalBorder()),
        ),
        PositionedDirectional(
          bottom: .33,
            end: .33,
            child: Stack(
              children: [
                Container(
                  padding: EdgeInsets.all(4.w),
                  width: 22.4.w,
                  height: 22.4.h,
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(36.36.r)
                  ),
                  child: Container(
                    decoration: ShapeDecoration(
                      color: AppColors.cF8F8F8,
                      shape: OvalBorder(),
                    ),
                  ),
                ),
                PositionedDirectional(
                  bottom: 1.39,
                  end: 1.8,
                  child: SvgPicture.asset(ImageConstants.penIcon)
                )
              ],
            ))
      ],
    );
  }
}
