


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
import '../widgets/forget_password/add_email_forget_password.dart';

class ForgetPasswordScreen extends StatelessWidget {
  const ForgetPasswordScreen({super.key});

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
                        Text('Forget Password ?',style: Theme.of(context).textTheme.displayMedium?.copyWith(
                          color: AppColors.primaryColor,
                          fontFamily: 'inter'
                        ),),
                        SpaceWidget(height: 11,),
                        Text('Don\’t Worry , it happens to the best of us\nplease enter your email address to reset\nyour password',style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                          color: AppColors.c757575
                        ),),
                        SpaceWidget(height: 34,),
                        ForgetPassAddEmail(),
                        Spacer(),
                        SharedButton(btnText: 'Reset Password', onPressedBtn:
                            (){
                                navigate(route: Routes.otpScreen, context: context);
                            }),
                        SpaceWidget(height: 26,)
                      ],
                    ),
                  ),
                )
              )

            ],
          ),
      ),
    );
  }
}


