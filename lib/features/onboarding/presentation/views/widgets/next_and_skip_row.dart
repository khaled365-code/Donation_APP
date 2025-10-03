

import 'package:donationist_app/core/common/helper_functions.dart';
import 'package:donationist_app/core/config/app_constants.dart';
import 'package:donationist_app/core/routes/routes.dart';
import 'package:donationist_app/core/services/cache_service.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../../core/utils/app_colors.dart';

class NextAndSkipRow extends StatelessWidget {
  const NextAndSkipRow({super.key,required this.pageController});

  final PageController pageController;
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 23.w),
      child: Row(
        children:
        [
          GestureDetector(
            onTap: () async
            {
              navigate(route: Routes.createAccountOrSignInScreen, context: context,replaced: true);
              await CacheService().setBool(key: AppConstants.onBoardingScreenIsSeen, value: true);
            },
            child: Text('Skip',style: Theme.of(context).textTheme.titleLarge?.copyWith(
              color: AppColors.c757575
            ),),
          ),
          Spacer(),
          SizedBox(
            height: 52.h,
            child: TextButton(
                onPressed: () async
                {
                  if(pageController.page!.round() ==3)
                    {
                      navigate(route: Routes.createAccountOrSignInScreen, context: context,replaced: true);
                      await CacheService().setBool(key: AppConstants.onBoardingScreenIsSeen, value: true);

                    }
                  pageController.animateToPage(pageController.page!.round()+1, duration: Duration(microseconds: 3000), curve: Curves.easeInOut);
                },
                style: TextButton.styleFrom(
                  backgroundColor: AppColors.primaryColor,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(16.r)
                  )
                ),
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 35),
                  child: Text('Next',style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                    color: Colors.white
                  ),),
                )),
          )
        ],
      ),
    );
  }
}
