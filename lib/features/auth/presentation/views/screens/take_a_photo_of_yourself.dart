import 'package:donationist_app/core/common/helper_functions.dart';
import 'package:donationist_app/core/routes/routes.dart';
import 'package:donationist_app/core/utils/app_assets.dart';
import 'package:donationist_app/core/widgets/shared_button.dart';
import 'package:donationist_app/features/auth/domain/entities/take_id_photo_instructions_entity.dart';
import 'package:donationist_app/features/auth/presentation/manager/take_photo_instructions_bloc/take_photo_instructions_bloc_bloc.dart';
import 'package:donationist_app/features/auth/presentation/views/widgets/auth_background_container.dart';
import 'package:donationist_app/features/auth/presentation/views/widgets/auth_foreground_container.dart';
import 'package:donationist_app/features/auth/presentation/views/widgets/control_auth_back_button_position.dart';
import 'package:donationist_app/features/auth/presentation/views/widgets/take_a_photo/take_photo_indicator_steps.dart';
import 'package:donationist_app/features/auth/presentation/views/widgets/take_a_photo/take_photo_instructions_column.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../../core/utils/app_colors.dart';
import '../../../../../core/widgets/space_widget.dart';
import '../widgets/auth_back_button.dart';

class TakePhotoOfYourselfScreen extends StatelessWidget {
  const TakePhotoOfYourselfScreen({super.key});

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
            ControlAuthBackButtonPosition(
              child: AuthBackButton(
              onBackBtnPressed: () {
                Navigator.pop(context);
                context.read<TakePhotoInstructionsBloc>().add(
                  DecreaseTakePhotoInstructionsPageEvent(),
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
                      SpaceWidget(height: 35),
                      Padding(
                        padding: EdgeInsets.symmetric(horizontal: 80.w),
                        child: TakePhotoIndicatorSteps(),
                      ),
                      SpaceWidget(height: 53),
                      Text(
                        'Take a Photo of Yourself',
                        style: Theme.of(context).textTheme.displayMedium
                            ?.copyWith(color: AppColors.primaryColor),
                      ),
                      SpaceWidget(height: 16),
                      Text(
                        'Please provide a clear photo of yourself.\nMake sure to hold the device at level center\nyour face',
                        style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                          color: AppColors.c757575,
                        ),
                      ),
                      SpaceWidget(height: 13),
                      AspectRatio(
                        aspectRatio: 375 / 239,
                        child: Image.asset(ImageConstants.idVerification2Image),
                      ),
                      SpaceWidget(height: 26),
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
                          navigate(
                            route: Routes.reviewAndConfirmScreen,
                            context: context,
                          );
                          context.read<TakePhotoInstructionsBloc>().add(IncreaseTakePhotoInstructionsPageEvent());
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
