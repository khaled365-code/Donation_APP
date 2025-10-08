import 'package:donationist_app/core/common/helper_functions.dart';
import 'package:donationist_app/core/utils/app_assets.dart';
import 'package:donationist_app/core/widgets/shared_button.dart';
import 'package:donationist_app/core/widgets/space_widget.dart';
import 'package:donationist_app/features/auth/domain/entities/take_id_photo_instructions_entity.dart';
import 'package:donationist_app/features/auth/presentation/manager/take_photo_instructions_bloc/take_photo_instructions_bloc_bloc.dart';
import 'package:donationist_app/features/auth/presentation/views/widgets/control_auth_back_button_position.dart';
import 'package:donationist_app/features/auth/presentation/views/widgets/take_a_photo/take_photo_indicator_steps.dart';
import 'package:donationist_app/features/auth/presentation/views/widgets/take_a_photo/take_photo_instructions_column.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../../core/routes/routes.dart';
import '../../../../../core/utils/app_colors.dart';
import '../widgets/auth_back_button.dart';
import '../widgets/auth_background_container.dart';
import '../widgets/auth_foreground_container.dart';

class TakePhotoOfYourIdScreen extends StatelessWidget {
  const TakePhotoOfYourIdScreen({super.key});

  static const List<TakeIdPhotoInstructionsEntity> takeIdPhotoInstructionsList =
      [
        TakeIdPhotoInstructionsEntity(
          instructionIcon: ImageConstants.miCardIcon,
          instructionText: 'position the ID within the frame',
        ),
        TakeIdPhotoInstructionsEntity(
          instructionIcon: ImageConstants.bloodDropIcon,
          instructionText: 'Make sure it is not blurred',
        ),
        TakeIdPhotoInstructionsEntity(
          instructionIcon: ImageConstants.cameraSmallIcon,
          instructionText: 'Hold the camera stable',
        ),
      ];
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

              },
            ),),
            Align(
              alignment: AlignmentDirectional.bottomCenter,
              child: AuthForegroundContainer(
                child: Padding(
                  padding: EdgeInsetsDirectional.only(start: 16.w, end: 16.w),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      SpaceWidget(height: 35),
                      Padding(
                        padding: EdgeInsets.symmetric(horizontal: 80.w),
                        child: TakePhotoIndicatorSteps()),
                      SpaceWidget(height: 53),
                      Text(
                        'Take a Photo of Your ID',
                        style: Theme.of(context).textTheme.displayMedium
                            ?.copyWith(color: AppColors.primaryColor),
                      ),
                      SpaceWidget(height: 16),
                      Text(
                        'Please provide a clear photo of your ID . Make\nsure to capture both sides and photograph\nthe entire ID in your Card',
                        style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                          color: AppColors.c757575,
                        ),
                      ),
                      SpaceWidget(height: 9),
                      AspectRatio(
                        aspectRatio: 375 / 230,
                        child: Image.asset(ImageConstants.idVerification1Image),
                      ),
                      SpaceWidget(height: 30),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          TakePhotoInstructionsColumn(
                            takeIdPhotoInstructionsList:
                                takeIdPhotoInstructionsList,
                          ),
                        ],
                      ),
                      Spacer(),
                      SharedButton(
                        btnText: 'Take a photo',
                        onPressedBtn: () {
                          context.read<TakePhotoInstructionsBloc>().add(
                            IncreaseTakePhotoInstructionsPageEvent(),
                          );
                          navigate(
                            route: Routes.takePhotoOfYourSelfScreen,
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
