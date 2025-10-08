



import 'package:donationist_app/core/common/helper_functions.dart';
import 'package:donationist_app/core/routes/routes.dart';
import 'package:donationist_app/core/widgets/shared_button.dart';
import 'package:donationist_app/core/widgets/space_widget.dart';
import 'package:donationist_app/features/auth/presentation/manager/login_bloc/login_bloc.dart';
import 'package:donationist_app/features/auth/presentation/views/widgets/auth_back_button.dart';
import 'package:donationist_app/features/auth/presentation/views/widgets/control_auth_back_button_position.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../../core/utils/app_assets.dart';
import '../../../../../core/utils/app_colors.dart';
import '../widgets/auth_background_container.dart';
import '../widgets/auth_foreground_container.dart';
import '../widgets/dividers_with_text_row.dart';
import '../widgets/first_and_second_text_parts.dart';
import '../widgets/login/email_login_field.dart';
import '../widgets/login/password_login_field.dart';
import '../widgets/login_option_container.dart';
import '../widgets/terms_and_conditions_agree.dart';


class SignInScreen extends StatelessWidget {
  const SignInScreen({super.key});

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
                    padding: EdgeInsetsDirectional.only(start: 16.w,end: 16.w),
                    child: SingleChildScrollView(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children:
                        [
                          SpaceWidget(height: 43,),
                          Text('Welcome Back',style: Theme.of(context).textTheme.displayMedium?.copyWith(
                            color: AppColors.primaryColor
                          ),),
                          SpaceWidget(height: 15,),
                          Text(
                            'We\'re excited to have you back, can\'t wait\nto see what you\'ve been up to since you\nlast logged in.',
                            style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                          color: AppColors.c757575
                          ),),
                          SpaceWidget(height: 30,),
                          LoginEmailAddressField(),
                          SpaceWidget(height: 16,),
                          LoginPasswordField(loginBloc: context.read<LoginBloc>(),),
                          SpaceWidget(height: 16,),
                          GestureDetector(
                            onTap: ()
                            {
                                navigate(route: Routes.forgetPassScreen, context: context);
                            },
                            child: Align(
                              alignment: AlignmentDirectional.centerEnd,
                              child: Text('Forgot Password',
                                overflow: TextOverflow.clip,
                                style: Theme.of(context).textTheme.bodySmall?.copyWith(
                                decoration: TextDecoration.underline,
                                decorationColor: AppColors.primaryColor,
                                decorationStyle: TextDecorationStyle.solid,
                                decorationThickness: 1,
                                color: AppColors.primaryColor
                              ),),
                            ),
                          ),
                          SpaceWidget(height: 27,),
                          SharedButton(btnText: 'Login', onPressedBtn: (){}),
                          SpaceWidget(height: 27,),
                          DividersWithTextRow(
                            text: 'Or sign in with',
                          ),
                          SpaceWidget(height: 35,),
                          LoginOptionContainer(
                            icon: ImageConstants.googleIcon,
                            loginOptionText: 'Log in With Google',
                          ),
                          SpaceWidget(height: 48,),
                          TermsAndConditionsAgree(),
                          SpaceWidget(height: 24,),
                          FirstAndSecondTextParts(
                            firstText: 'Don\'t have an account?',
                            secText: 'Sign Up ',
                            onSecTextPressed: ()
                            {
                              navigate(route: Routes.signUpScreen, context: context);
                            },
                          )
                      
                        
                      
                      
                      
                        ],
                      ),
                    ),
                  ),
                ),
              )


            ],
          ),
      ),
    );
  }
}




