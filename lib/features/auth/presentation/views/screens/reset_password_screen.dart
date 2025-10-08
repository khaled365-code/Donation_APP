



import 'package:donationist_app/core/utils/app_colors.dart';
import 'package:donationist_app/core/widgets/space_widget.dart';
import 'package:donationist_app/features/auth/presentation/views/widgets/control_auth_back_button_position.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../../core/widgets/shared_button.dart';
import '../widgets/auth_back_button.dart';
import '../widgets/auth_background_container.dart';
import '../widgets/auth_foreground_container.dart';
import '../widgets/reset_password/add_password_reset_pass_field.dart';
import '../widgets/reset_password/reset_pass_confirm_pass_field.dart';

class ResetPasswordScreen extends StatelessWidget {
  const ResetPasswordScreen({super.key});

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
                        Text('Reset Password',style: Theme.of(context).textTheme.displayMedium?.copyWith(
                            color: AppColors.primaryColor
                        ),),
                        SpaceWidget(height: 8,),
                        Text('Your new password must be different from previously used password',style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                          color: AppColors.c757575
                        ),),
                        SpaceWidget(height: 40,),
                        AddPasswordResetPasswordField(),
                        SpaceWidget(height: 17,),
                        ConfirmPassResetPasswordField(),
                        Spacer(),
                        SharedButton(btnText: 'Reset', onPressedBtn: (){},),
                        SpaceWidget(height: 26,)


                      ],
                    ),
                  ),),)

            ],
          ),),
    );
  }
}




