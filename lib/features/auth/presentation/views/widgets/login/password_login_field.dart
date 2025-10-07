


import 'package:donationist_app/core/utils/app_colors.dart';
import 'package:donationist_app/features/auth/presentation/manager/login_bloc/login_bloc.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import '../../../../../../core/utils/app_assets.dart';
import '../../../../../../core/widgets/custom_outlined_text_field_widget.dart';

class LoginPasswordField extends StatefulWidget {
  const LoginPasswordField({
    super.key,required this.loginBloc
  });

  final LoginBloc loginBloc;

  @override
  State<LoginPasswordField> createState() => _LoginPasswordFieldState();
}

class _LoginPasswordFieldState extends State<LoginPasswordField> {


  bool secureText=true;
  @override
  Widget build(BuildContext context) {
    return CustomOutlinedTextField(
      contentPadding: EdgeInsetsDirectional.symmetric(vertical: 12,horizontal: 22),
      controller: widget.loginBloc.passwordController,
      keyBoardType: TextInputType.visiblePassword,
      hintText: 'Password',
      obSecureText: secureText,
      suffix: GestureDetector(
        onTap: ()
        {
          setState(() {
            secureText=!secureText;
          });
        },
        child: SizedBox(
            width: 20,
            child: Center(child: Padding(
              padding:  EdgeInsetsDirectional.only(end: 19.w),
              child: secureText==false? SvgPicture.asset(ImageConstants.passwordVisibleIcon) :
              Icon(Icons.visibility_off,color: AppColors.primaryColor,),
            ))),
      ),
    );
  }
}
