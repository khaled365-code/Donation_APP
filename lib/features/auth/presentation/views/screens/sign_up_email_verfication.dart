



import 'package:donationist_app/features/auth/presentation/views/widgets/control_auth_back_button_position.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../../core/common/helper_functions.dart';
import '../../../../../core/routes/routes.dart';
import '../../../../../core/utils/app_colors.dart';
import '../../../../../core/widgets/shared_button.dart';
import '../../../../../core/widgets/space_widget.dart';
import '../../manager/sign_up_bloc/sign_up_bloc.dart';
import '../widgets/auth_back_button.dart';
import '../widgets/auth_background_container.dart';
import '../widgets/auth_foreground_container.dart';
import '../widgets/first_and_second_text_parts.dart';
import '../widgets/otp_containers_widget.dart';
import '../widgets/sign_up_steps_tiles.dart';


class SignUpEmailVerification extends StatelessWidget {
  const SignUpEmailVerification({super.key});



  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
          child: Stack(
            children:
            [
              AuthBackgroundContainer(),
              ControlAuthBackButtonPosition(child: AuthBackButton(
                onBackBtnPressed: ()
                {
                  Navigator.pop(context);
                },
              ),),
              Align(
                alignment: AlignmentDirectional.bottomCenter,
                child: AuthForegroundContainer(
                    child: Padding(
                      padding: EdgeInsetsDirectional.only(start: 16.w,end: 16.w),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children:
                        [
                          SpaceWidget(height: 15,),
                          SignUpStepsTiles(),
                          SpaceWidget(height: 27,),
                          Text('Verification',style: Theme.of(context).textTheme.displayMedium?.copyWith(
                            color: AppColors.primaryColor,
                          ),),
                          SpaceWidget(height: 16,),
                          Text('We have sent a code to the email Enter it\nbelow to confirm your account',style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                              color: AppColors.c757575
                          ),),
                          SpaceWidget(height: 27,),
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
                              btnText: 'Confirm Account',
                              onPressedBtn: ()
                              {
                              navigate(route: Routes.fillYourProfileScreen, context: context);
                              context.read<SignupBloc>().add(IncreaseCurrentSignupProcessPage());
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
