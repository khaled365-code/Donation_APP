



import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../../core/utils/app_colors.dart';

class DividersWithTextRow extends StatelessWidget {
  const DividersWithTextRow({super.key,required this.text});


  final String text;
  @override
  Widget build(BuildContext context) {
    return Row(
      children:
      [
        Expanded(
          child: Divider(
            color: AppColors.cE0E0E0,
          ),
        ),
        Padding(
          padding: EdgeInsets.symmetric(horizontal: 4.w),
          child: Text(text,style: Theme.of(context).textTheme.bodySmall?.copyWith(
            color: AppColors.c9E9E9E
          ),),),
        Expanded(
          child: Divider(
            color: AppColors.cE0E0E0,
          ),
        ),

      ],
    );
  }
}
