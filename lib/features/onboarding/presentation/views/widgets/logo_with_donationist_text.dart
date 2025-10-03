


import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import '../../../../../core/utils/app_assets.dart';

class LogoWithDonationistText extends StatelessWidget {
  const LogoWithDonationistText({super.key});

  @override
  Widget build(BuildContext context) {
    return  SizedBox(
      height: 63.h,
        child: SvgPicture.asset(ImageConstants.logoWithAppNameIcon));


    //   SizedBox(
    //   height: 63.h,
    //   child: Row(
    //     mainAxisAlignment: MainAxisAlignment.center,
    //     children:
    //     [
    //       Padding(
    //         padding: const EdgeInsets.symmetric(vertical: 15),
    //         child: Image.asset(ImageConstants.donationSmallImage),
    //       ),
    //       SpaceWidget(width: 5,),
    //       Text("Donationist",style: TextStyle(fontSize: 20,fontWeight: FontWeight.bold),)
    //
    //     ],
    //   ),
    // );
  }
}
