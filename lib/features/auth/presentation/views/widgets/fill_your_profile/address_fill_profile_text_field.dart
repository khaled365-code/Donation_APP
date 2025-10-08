


import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';

import '../../../../../../core/utils/app_assets.dart';
import '../../../../../../core/widgets/custom_outlined_text_field_widget.dart';

class AddressFillProfileField extends StatelessWidget {
  const AddressFillProfileField({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return CustomOutlinedTextField(
        contentPadding: EdgeInsetsDirectional.only(top: 11.h,bottom: 12.h,start: 16.w,end: 18.w),
        suffix: SizedBox(
          width: 24,
          child: Center(child: SvgPicture.asset(ImageConstants.addressLocationIcon)),
        ),
        hintText: 'Address',
        controller: TextEditingController(),
        keyBoardType: TextInputType.text);
  }
}
