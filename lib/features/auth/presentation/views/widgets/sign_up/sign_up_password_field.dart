

import 'package:donationist_app/core/utils/app_colors.dart';
import 'package:donationist_app/features/auth/presentation/manager/sign_up_bloc/sign_up_bloc.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import '../../../../../../core/utils/app_assets.dart';
import '../../../../../../core/widgets/custom_outlined_text_field_widget.dart';

class SignupPasswordTextField extends StatefulWidget {
  const SignupPasswordTextField({
    super.key,required this.signupBloc
  });

  final SignupBloc signupBloc;

  @override
  State<SignupPasswordTextField> createState() => _SignupPasswordTextFieldState();
}

class _SignupPasswordTextFieldState extends State<SignupPasswordTextField> {

  bool secureText=true;
  @override
  Widget build(BuildContext context) {
    return CustomOutlinedTextField(
        suffix: GestureDetector(
          onTap: ()
          {
            setState(() {
              secureText=!secureText;
            });
          },
          child: SizedBox(
              width: 20.w,
              child: Center(child: secureText==false? SvgPicture.asset(ImageConstants.passwordVisibleIcon):Icon(Icons.visibility_off,color: AppColors.primaryColor,))),
        ),
        contentPadding: EdgeInsetsDirectional.only(top: 11.h,bottom: 12.h,start: 15.w,end: 14.w),
        hintText: 'Password',
        obSecureText: secureText,
        controller: widget.signupBloc.passwordController,
        keyBoardType: TextInputType.visiblePassword);
  }
}