

import 'package:donationist_app/core/widgets/space_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import '../../../../../core/utils/app_colors.dart';

class LoginOptionContainer extends StatelessWidget {
  const LoginOptionContainer({super.key, required this.icon, required this.loginOptionText});

  final String icon,loginOptionText;
  @override
  Widget build(BuildContext context) {
    return Container(
      height: 52.h,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(15.r),
        border: Border.all(
          color: AppColors.cC2C2C2,
          width: 1.w
        )
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children:
        [
          SvgPicture.asset(icon),
          SpaceWidget(width: 22,),
          Text(loginOptionText,style: Theme.of(context).textTheme.bodyLarge?.copyWith(
            color: Colors.black
          ),)
        ],
      ),
    );
  }
}
