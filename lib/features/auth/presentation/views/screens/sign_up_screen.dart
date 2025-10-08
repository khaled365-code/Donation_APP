


import 'package:donationist_app/core/common/helper_functions.dart';
import 'package:donationist_app/core/utils/app_assets.dart';
import 'package:donationist_app/core/widgets/space_widget.dart';
import 'package:donationist_app/features/auth/presentation/manager/sign_up_bloc/sign_up_bloc.dart';
import 'package:donationist_app/features/auth/presentation/views/widgets/control_auth_back_button_position.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../../core/routes/routes.dart';
import '../../../../../core/utils/app_colors.dart';
import '../../../../../core/widgets/shared_button.dart';
import '../widgets/auth_back_button.dart';
import '../widgets/auth_background_container.dart';
import '../widgets/auth_foreground_container.dart';
import '../widgets/dividers_with_text_row.dart';
import '../widgets/first_and_second_text_parts.dart';
import '../widgets/login_option_container.dart';
import '../widgets/sign_up/sign_up_confirm_pass_field.dart';
import '../widgets/sign_up/sign_up_email_field.dart';
import '../widgets/sign_up/sign_up_password_field.dart';
import '../widgets/sign_up_steps_tiles.dart';
import '../widgets/terms_and_conditions_agree.dart';


class SignUpScreen extends StatelessWidget {
  const SignUpScreen({super.key});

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
                 child: SingleChildScrollView(
                   child: Padding(
                     padding: EdgeInsetsDirectional.only(start: 16.w,end: 16.w),
                     child: Column(
                       crossAxisAlignment: CrossAxisAlignment.start,
                      children:
                      [
                        SpaceWidget(height: 15,),
                        SignUpStepsTiles(),
                        SpaceWidget(height: 27,),
                        Text('Create Your Account',style: Theme.of(context).textTheme.displayMedium?.copyWith(
                          color: AppColors.primaryColor
                        ),),
                        SpaceWidget(height: 16,),
                        Text('Sign up now and start exploring all that our\napp has to offer. We\'re excited to welcome\nyou to our community!',
                            style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                          color: AppColors.c757575,)),
                        SpaceWidget(height: 22,),
                        SignupEmailTextField(),
                        SpaceWidget(height: 16,),
                        SignupPasswordTextField(signupBloc: context.read<SignupBloc>(),),
                        SpaceWidget(height: 16,),
                        SignupConfirmPasswordTextField(signupBloc: context.read<SignupBloc>(),),
                        SpaceWidget(height: 26,),
                        SharedButton(btnText: 'Create Account',
                          onPressedBtn: ()
                          {
                            navigate(route: Routes.signUpEmailVerificationScreen, context: context,);
                          },),
                        SpaceWidget(height: 20,),
                        DividersWithTextRow(text: 'Or sign in with'),
                        SpaceWidget(height: 24,),
                        LoginOptionContainer(
                            icon: ImageConstants.googleIcon,
                            loginOptionText: 'Log in With Google'),
                        SpaceWidget(height: 23,),
                        TermsAndConditionsAgree(),
                        SpaceWidget(height: 30,),
                        FirstAndSecondTextParts(
                          firstText: 'Already have an account ',
                          secText: 'Sign In ',
                          onSecTextPressed: (){
                           Navigator.pop(context);
                          },
                        ),
                        SpaceWidget(height: 26,),

                   
                      ],
                                     ),
                   ),
                 )),
              )
            ],
          ),),
    );
  }
}






