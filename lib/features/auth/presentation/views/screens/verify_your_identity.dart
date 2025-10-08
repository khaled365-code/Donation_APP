import 'package:donationist_app/core/widgets/shared_button.dart';
import 'package:donationist_app/features/auth/presentation/views/widgets/control_auth_back_button_position.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import '../../../../../core/common/helper_functions.dart';
import '../../../../../core/routes/routes.dart';
import '../../../../../core/utils/app_assets.dart';
import '../../../../../core/utils/app_colors.dart';
import '../../../../../core/widgets/space_widget.dart';
import '../../manager/sign_up_bloc/sign_up_bloc.dart';
import '../widgets/auth_back_button.dart';
import '../widgets/auth_background_container.dart';
import '../widgets/auth_foreground_container.dart';
import '../widgets/sign_up_steps_tiles.dart';

class VerifyYourIdentityScreen extends StatelessWidget {
  const VerifyYourIdentityScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Stack(
          children: [
            AuthBackgroundContainer(),
            ControlAuthBackButtonPosition(child: AuthBackButton(
              onBackBtnPressed: () {
                Navigator.pop(context);
                context.read<SignupBloc>().add(
                  DecreaseCurrentSignupProcessPage(),
                );
              },
            ),),
            Align(
              alignment: AlignmentDirectional.bottomCenter,
              child: AuthForegroundContainer(
                child: Padding(
                  padding: EdgeInsets.symmetric(horizontal: 16.w),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      SpaceWidget(height: 22),
                      SignUpStepsTiles(),
                      SpaceWidget(height: 35),
                      Text(
                        'Verify Your Identity',
                        style: Theme.of(context).textTheme.displayMedium
                            ?.copyWith(color: AppColors.primaryColor),
                      ),
                      SpaceWidget(height: 16),
                      Text(
                        'To create your account, we need to verify\nyour identity using your National ID. This\nensures your information is safe and secure.',
                        style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                          color: AppColors.c757575,
                        ),
                      ),
                      SpaceWidget(height: 48),
                      Center(
                        child: Container(
                          padding: EdgeInsetsDirectional.all(88.w),
                          decoration: BoxDecoration(
                            color: AppColors.cF4F8FF,
                            borderRadius: BorderRadius.circular(120.r),
                          ),
                          child: SvgPicture.asset(
                            ImageConstants.faceIdentityIcon,
                          ),
                        ),
                      ),
                      Spacer(),
                      SharedButton(
                        btnText: 'Continue',
                        onPressedBtn: () {
                          navigate(
                            route: Routes.takePhotoOfYourIdScreen,
                            context: context,
                          );
                        },
                      ),
                      SpaceWidget(height: 20),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
