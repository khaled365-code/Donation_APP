import 'package:donationist_app/core/widgets/space_widget.dart';
import 'package:donationist_app/features/auth/presentation/manager/take_photo_instructions_bloc/take_photo_instructions_bloc_bloc.dart';
import 'package:donationist_app/features/auth/presentation/views/widgets/auth_back_button.dart';
import 'package:donationist_app/features/auth/presentation/views/widgets/auth_background_container.dart';
import 'package:donationist_app/features/auth/presentation/views/widgets/auth_foreground_container.dart';
import 'package:donationist_app/features/auth/presentation/views/widgets/control_auth_back_button_position.dart';
import 'package:donationist_app/features/auth/presentation/views/widgets/take_a_photo/take_photo_indicator_steps.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class ReviewAndConfirmScreen extends StatelessWidget {
  const ReviewAndConfirmScreen({super.key});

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
                    children: [
                      SpaceWidget(height: 35),
                      Padding(
                        padding: EdgeInsets.symmetric(horizontal: 80.w),
                        child: TakePhotoIndicatorSteps(),
                      ),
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
