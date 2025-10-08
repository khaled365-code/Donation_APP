import 'package:donationist_app/core/common/helper_functions.dart';
import 'package:donationist_app/core/routes/routes.dart';
import 'package:donationist_app/features/auth/presentation/views/widgets/control_auth_back_button_position.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../../core/utils/app_colors.dart';
import '../../../../../core/widgets/phone_text_form_field.dart';
import '../../../../../core/widgets/shared_button.dart';
import '../../../../../core/widgets/space_widget.dart';
import '../../manager/sign_up_bloc/sign_up_bloc.dart';
import '../widgets/auth_back_button.dart';
import '../widgets/auth_background_container.dart';
import '../widgets/auth_foreground_container.dart';
import '../widgets/fill_your_profile/address_fill_profile_text_field.dart';
import '../widgets/fill_your_profile/birth_date_fill_profile_field.dart';
import '../widgets/fill_your_profile/blood_sign_text_field.dart';
import '../widgets/fill_your_profile/blood_type_text_field.dart';
import '../widgets/fill_your_profile/first_name_fill_profile_field.dart';
import '../widgets/fill_your_profile/gender_text_field.dart';
import '../widgets/fill_your_profile/last_name_fill_profile_field.dart';
import '../widgets/sign_up_steps_tiles.dart';
import '../widgets/user_profile_image_container.dart';

class FillYourProfileScreen extends StatelessWidget {
  const FillYourProfileScreen({super.key});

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
                  context.read<SignupBloc>().add(
                    DecreaseCurrentSignupProcessPage(),
                  );
                },
              ),
            ),
            Align(
              alignment: AlignmentDirectional.bottomCenter,
              child: AuthForegroundContainer(
                child: Padding(
                  padding: EdgeInsetsDirectional.only(start: 16.w, end: 16.w),
                  child: SingleChildScrollView(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        SpaceWidget(height: 5),
                        SignUpStepsTiles(),
                        SpaceWidget(height: 24),
                        Text(
                          'Fill Your Profile',
                          style: Theme.of(context).textTheme.displayMedium
                              ?.copyWith(color: AppColors.primaryColor),
                        ),
                        SpaceWidget(height: 10),
                        Text(
                          'Please take a few minutes to fill out your\nprofile with as much detail as possible.',
                          style: Theme.of(context).textTheme.bodyMedium
                              ?.copyWith(color: AppColors.c757575),
                        ),
                        SpaceWidget(height: 10),
                        Center(child: UserProfileImageContainer()),
                        SpaceWidget(height: 15),
                        Row(
                          children: [
                            Expanded(child: FirstNameFillProfileField()),
                            SpaceWidget(width: 23),
                            Expanded(child: LastNameFillProfileField()),
                          ],
                        ),
                        SpaceWidget(height: 16),
                        BirthDateFillProfileField(),
                        SpaceWidget(height: 16),
                        PhoneTextFormField(controller: TextEditingController()),
                        SpaceWidget(height: 16),
                        AddressFillProfileField(),
                        SpaceWidget(height: 16),
                        Row(
                          children: [
                            Expanded(child: BloodTypeFillProfileField()),
                            SpaceWidget(width: 19),
                            Expanded(child: BloodSignFillProfileField()),
                          ],
                        ),
                        SpaceWidget(height: 16),
                        GenderFillProfileField(),
                        SpaceWidget(height: 20),
                        SharedButton(
                          btnText: 'Submit',
                          onPressedBtn: () {
                            navigate(
                              route: Routes.verifyYourIdentityScreen,
                              context: context,
                            );
                            context.read<SignupBloc>().add(
                              IncreaseCurrentSignupProcessPage(),
                            );
                          },
                        ),
                        SpaceWidget(height: 12),
                      ],
                    ),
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
