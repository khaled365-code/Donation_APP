



import 'package:donationist_app/core/common/helper_functions.dart';
import 'package:donationist_app/core/config/app_constants.dart';
import 'package:donationist_app/core/routes/routes.dart';
import 'package:donationist_app/core/services/cache_service.dart';
import 'package:donationist_app/core/utils/app_Assets.dart';
import 'package:donationist_app/core/widgets/shared_button.dart';
import 'package:donationist_app/features/onboarding/domain/entities/page_view_data_entity.dart';
import 'package:donationist_app/features/onboarding/presentation/views/widgets/page_view_item.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../../core/widgets/space_widget.dart';
import 'active_dot_indicator.dart';
import 'inactive_dot_indicator.dart';
import 'next_and_skip_row.dart';


class PageViewBody extends StatefulWidget {
  const PageViewBody({super.key});

  static  const List<PageViewDataEntity> pageViewDataList=[
    PageViewDataEntity(mainImage: ImageConstants.hospitalCareImage, title: 'Easy to Save people', descText: 'Your blood is precious Donate saves\na life & make it divine.'),
    PageViewDataEntity(mainImage: ImageConstants.hospitalPageViewItemImage2, title: 'check your eligibility', descText: 'Complete part of the process from\nthe comfort of your home and save your time'),
    PageViewDataEntity(mainImage: ImageConstants.moneyDonationImage, title: 'Money Donation', descText: 'Your Donation will go towards\nhelping those in need and making a\nreal difference in people\'s lives'),
    PageViewDataEntity(mainImage: ImageConstants.medicationDonationImage, title: 'Medication donation', descText: 'Share your Unused Medications.\nYour Generosity Can Bring Healing To\nThose Without Access'),
  ];

  @override
  State<PageViewBody> createState() => _PageViewBodyState();
}

class _PageViewBodyState extends State<PageViewBody> {

  int currentPage=0;
  late PageController pageController;

  @override
  void initState() {
    super.initState();
    pageController=PageController();
    pageController.addListener((){
      setState(() {
        currentPage=pageController.page!.round();
      });
    });
  }

  @override
  void dispose() {
    pageController.dispose();
    super.dispose();
  }
  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Column(
        children: [
          Expanded(
            child: PageView.builder(
              itemCount: 4,
              controller: pageController,
              itemBuilder: (context,index)=>PageViewItem(pageViewDataEntity: PageViewBody.pageViewDataList[index]),
            ),
          ),
          SpaceWidget(height: 81,),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: List.generate(4,(index)=>Padding(
              padding: EdgeInsetsDirectional.only(end: 7.w),
              child: index==currentPage? ActiveDotIndicator(): InactiveDotIndicator(),
            ))),
            SpaceWidget(height: 89,),
            currentPage==3?
            Padding(
                padding: EdgeInsetsDirectional.only(bottom: 32.h,end: 26.w,start: 38.w),
                child: SharedButton(
                 btnText: 'Get Started',
                 onPressedBtn: ()async
                 {
                   navigate(route: Routes.createAccountOrSignInScreen, context: context,replaced: true);
                   await CacheService().setBool(key: AppConstants.onBoardingScreenIsSeen, value: true);
                 },
            ),):
            Padding(
                padding: EdgeInsetsDirectional.only(bottom: 32.h),
                child: NextAndSkipRow(
                  pageController: pageController,
                )),

        ],
      ),
    );
  }
}
