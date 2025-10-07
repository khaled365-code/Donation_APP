


import 'package:donationist_app/core/widgets/space_widget.dart';
import 'package:donationist_app/features/onboarding/domain/entities/page_view_data_entity.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../../core/utils/app_colors.dart';

class PageViewItem extends StatelessWidget {
  const PageViewItem({super.key, required this.pageViewDataEntity});

  final PageViewDataEntity pageViewDataEntity;
  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      clipBehavior: Clip.none,
      child: Column(
        children:
        [
          Image.asset(pageViewDataEntity.mainImage),
          SpaceWidget(height: 32,),
          Text(pageViewDataEntity.title,style: Theme.of(context).textTheme.headlineLarge?.copyWith(
            color: AppColors.textColors[0]
          ),),
          SpaceWidget(height: 32,),
          Padding(
            padding:  EdgeInsetsDirectional.only(start: 35.w,end: 33.w),
            child: Text(pageViewDataEntity.subTitle,style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                color: AppColors.c757575
            ),),
          )
        ],
      ),
    );
  }
}
