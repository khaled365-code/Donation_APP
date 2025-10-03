


import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../../../core/widgets/custom_outlined_text_field_widget.dart';

class LastNameFillProfileField extends StatelessWidget {
  const LastNameFillProfileField({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return CustomOutlinedTextField(
        contentPadding: EdgeInsetsDirectional.only(top: 11.h,bottom: 12.h,start: 16.w),
        hintText: 'Last Name', controller: TextEditingController(), keyBoardType: TextInputType.text);
  }
}