import 'package:donationist_app/features/auth/presentation/manager/take_photo_instructions_bloc/take_photo_instructions_bloc_bloc.dart';
import 'package:donationist_app/features/auth/presentation/views/widgets/take_a_photo/current_step_take_photo_container.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../../../core/utils/app_colors.dart';

class TakePhotoIndicatorSteps extends StatelessWidget {
  const TakePhotoIndicatorSteps({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<
      TakePhotoInstructionsBloc,
      TakePhotoInstructionsBlocState
    >(
      builder: (context, state) {
        return state.currentTakePhotoInstructionsPage == 0
            ? Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: List.generate(
                  3,
                  (index) => Expanded(
                    child: index != 0
                        ? CurrentStepTakePhotoContainer(
                            containerColor: AppColors.cD9D9D9,
                          )
                        : CurrentStepTakePhotoContainer(),
                  ),
                ),
              )
            : state.currentTakePhotoInstructionsPage == 1
            ? Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: List.generate(
                  3,
                  (index) => Expanded(
                    child: index == 2
                        ? CurrentStepTakePhotoContainer(
                            containerColor: AppColors.cD9D9D9,
                          )
                        : CurrentStepTakePhotoContainer(),
                  ),
                ),
              )
            : Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: List.generate(
                  3,
                  (index) => Expanded(child: CurrentStepTakePhotoContainer()),
                ),
              );
      },
    );
  }
}
