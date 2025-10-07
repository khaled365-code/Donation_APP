import 'package:donationist_app/core/common/helper_functions.dart';
import 'package:donationist_app/core/utils/app_assets.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../../core/routes/routes.dart';
import '../../../../../core/utils/app_colors.dart';
import '../../../../../core/widgets/shared_button.dart';
import '../../../../../core/widgets/space_widget.dart';

class CreateAccountOrSignInScreen extends StatelessWidget {
  const CreateAccountOrSignInScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: Column(
            children: [
              Spacer(),
              SizedBox(
                width: 156,
                child: Image.asset(ImageConstants.donationLogo1024Image),
              ),
              Spacer(),
              SharedButton(
                btnText: 'Sign In',
                onPressedBtn: () {
                  navigate(route: Routes.signInScreen, context: context);
                },
              ),
              SpaceWidget(height: 20),
              ElevatedButton(
                style: ElevatedButton.styleFrom(
                  elevation: 0,
                  overlayColor: Colors.white,
                  fixedSize: Size(MediaQuery.sizeOf(context).width, 44),
                  backgroundColor: AppColors.backgroundColors[0],
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(15.r),
                    side: BorderSide(color: AppColors.primaryColor, width: 1),
                  ),
                ),
                onPressed: ()
                {
                  navigate(route: Routes.signUpScreen, context: context);
                },
                child: Text('Create Account'),
              ),
              SpaceWidget(height: 41),
            ],
          ),
        ),
      ),
    );
  }
}
