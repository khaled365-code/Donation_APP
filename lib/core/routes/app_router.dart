import 'package:donationist_app/core/routes/routes.dart';
import 'package:donationist_app/features/auth/presentation/manager/login_bloc/login_bloc.dart';
import 'package:donationist_app/features/auth/presentation/manager/take_photo_instructions_bloc/take_photo_instructions_bloc_bloc.dart';
import 'package:donationist_app/features/auth/presentation/views/screens/fill_your_profile_screen.dart';
import 'package:donationist_app/features/auth/presentation/views/screens/review_and_confirm_screen.dart';
import 'package:donationist_app/features/auth/presentation/views/screens/take_a_photo_of_yourself.dart';
import 'package:donationist_app/features/onboarding/presentation/views/screens/onboarding_screen.dart';
import 'package:donationist_app/features/auth/presentation/views/screens/otp_forget_pass_screen.dart';
import 'package:donationist_app/features/auth/presentation/views/screens/sign_in_screen.dart';
import 'package:donationist_app/features/auth/presentation/views/screens/sign_up_screen.dart';
import 'package:donationist_app/features/auth/presentation/views/screens/verify_your_identity.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../features/auth/presentation/manager/sign_up_bloc/sign_up_bloc.dart';
import '../../features/auth/presentation/views/screens/create_account_or_sign_in_screen.dart';
import '../../features/auth/presentation/views/screens/forget_password_screen.dart';
import '../../features/auth/presentation/views/screens/reset_password_screen.dart';
import '../../features/auth/presentation/views/screens/sign_up_email_verfication.dart';
import '../../features/auth/presentation/views/screens/take_a_photo_of_your_id.dart';
import '../services/service_locator.dart';

class AppRouter {
  static Route onGenerateRoutes(RouteSettings settings) {
    switch (settings.name) {
      case Routes.onBoardingScreen:
        return _buildScreen(widget: OnboardingScreen());

      case Routes.signInScreen:
        return _buildScreen(
          widget: BlocProvider(
          create: (context) => LoginBloc(),
          child: SignInScreen(),
        ));

      case Routes.resetPasswordScreen:
        return _buildScreen(widget: ResetPasswordScreen());

      case Routes.signUpEmailVerificationScreen:
        return _buildScreen(
          widget: BlocProvider.value(
            value: locator<SignupBloc>(),
            child: SignUpEmailVerification(),
          ),
        );

      case Routes.takePhotoOfYourIdScreen:
        return _buildScreen(
          widget: BlocProvider.value(
            value: locator<TakePhotoInstructionsBloc>(),
            child: TakePhotoOfYourIdScreen(),
          ),
        );

      case Routes.signUpScreen:
        return _buildScreen(
          widget: BlocProvider.value(
            value: locator<SignupBloc>(),
            child: SignUpScreen(),
          ),
        );

      case Routes.reviewAndConfirmScreen:
        return _buildScreen(
          widget: BlocProvider.value(
            value: locator<TakePhotoInstructionsBloc>(),
            child: ReviewAndConfirmScreen(),
          ),
        );

      case Routes.verifyYourIdentityScreen:
        return _buildScreen(
          widget: BlocProvider.value(
            value: locator<SignupBloc>(),
            child: VerifyYourIdentityScreen(),
          ),
        );

      case Routes.fillYourProfileScreen:
        return _buildScreen(
          widget: BlocProvider.value(
            value: locator<SignupBloc>(),
            child: FillYourProfileScreen(),
          ),
        );

      case Routes.forgetPassScreen:
        return _buildScreen(widget: ForgetPasswordScreen());

      case Routes.otpScreen:
        return _buildScreen(widget: OtpScreen());

      case Routes.createAccountOrSignInScreen:
        return _buildScreen(widget: CreateAccountOrSignInScreen());

      case Routes.takePhotoOfYourSelfScreen:
        return _buildScreen(
          widget: BlocProvider.value(
            value: locator<TakePhotoInstructionsBloc>(),
            child: TakePhotoOfYourselfScreen(),
          ),
        );

      default:
        return _buildDefaultScreen();
    }
  }

  static MaterialPageRoute _buildScreen({
    required Widget widget,
    RouteSettings? settings,
  }) {
    return MaterialPageRoute(builder: (context) => widget, settings: settings);
  }

  static MaterialPageRoute _buildDefaultScreen() =>
      MaterialPageRoute(
        builder: (context) =>
            Scaffold(
              body: SafeArea(child: Center(child: Text('Wrong Route!!!!'))),
            ),
      );
}
