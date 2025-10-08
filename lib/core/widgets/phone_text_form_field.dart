


import 'package:donationist_app/core/widgets/space_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../utils/app_assets.dart';
import '../utils/app_colors.dart';

class PhoneTextFormField extends StatelessWidget {
  const PhoneTextFormField({super.key,required this.controller});

  final TextEditingController controller;
  @override
  Widget build(BuildContext context) {
    return Container(
      width: MediaQuery.sizeOf(context).width,
      height: 55.h,
      decoration: BoxDecoration(
        color: AppColors.cFDFDFF,
        borderRadius: BorderRadius.circular(10.r),
        border: Border.all(
          color: AppColors.cC9C9C9,
          width: 1.w
        )
      ),
      child: Padding(
        padding:  EdgeInsetsDirectional.only(start: 16.5.w),
        child: Row(
          children:
          [
            DropdownButton(
                underline: SizedBox.shrink(),
                icon: Padding(
                  padding: const EdgeInsetsDirectional.only(start: 10.5),
                  child: SvgPicture.asset(ImageConstants.arrowDownBlackIcon),
                ),
                items: [
                DropdownMenuItem(
                child: Text('data'))], onChanged: (value){}),
            SpaceWidget(width: 16.28,),
            Container(
                height: 55.h-(16.h+15.h),
                width: 2,
                color: AppColors.cC9C9C9),
            SpaceWidget(width: 16,),
            Expanded(
              child: TextFormField(
                controller: controller,
                decoration: InputDecoration(
                  contentPadding: EdgeInsetsDirectional.zero,
                  hintText: 'Phone Number',
                  enabledBorder: InputBorder.none,
                  focusedBorder: InputBorder.none,
                  focusedErrorBorder: InputBorder.none,
                  errorBorder: InputBorder.none,
                ),
              ),
            )
          ],
        ),
      ),
    );
  }
}
