


import 'package:donationist_app/core/common/helper_functions.dart';
import 'package:donationist_app/core/routes/routes.dart';
import 'package:donationist_app/core/widgets/shared_button.dart';
import 'package:donationist_app/core/widgets/space_widget.dart';
import 'package:donationist_app/features/auth/presentation/views/widgets/control_auth_back_button_position.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../../core/utils/app_colors.dart';
import '../widgets/auth_back_button.dart';
import '../widgets/auth_background_container.dart';
import '../widgets/auth_foreground_container.dart';
import '../widgets/first_and_second_text_parts.dart';
import '../widgets/otp_containers_widget.dart';

class OtpScreen extends StatelessWidget {
  const OtpScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
          child: Stack(
        children:
        [
          AuthBackgroundContainer(),
          ControlAuthBackButtonPosition(child: AuthBackButton()),
          Align(
            alignment: AlignmentDirectional.bottomCenter,
            child: AuthForegroundContainer(
             child: Padding(
               padding: EdgeInsetsDirectional.only(top: 43.h,start: 16.w,end: 16.w),
               child: Column(
                 crossAxisAlignment: CrossAxisAlignment.start,
                children:
                [
                   Text('Verification',style: Theme.of(context).textTheme.displayMedium?.copyWith(
                     color: AppColors.primaryColor,
                   ),),
                  SpaceWidget(height: 8,),
                  Text('We have sent a code to the email Enter it below to confirm your account',style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                    color: AppColors.c757575
                  ),),
                  SpaceWidget(height: 36,),
                  OtpContainersWidget(),
                  SpaceWidget(height: 36,),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.start,
                    children: [
                      FirstAndSecondTextParts(
                          firstText: 'Didn’t Receive a code?',
                          secText: 'Resend it ',
                          onSecTextPressed: (){}),
                    ],
                  ),
                  Spacer(),
                  SharedButton(
                      btnText: 'Next',
                      onPressedBtn: (){
                        navigate(route: Routes.resetPasswordScreen, context: context);
                      }),
                  SpaceWidget(height: 26,),

                ],
                           ),
             )),
          )

        ],
      )),
    );
  }
}
