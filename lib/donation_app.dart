

import 'package:donationist_app/core/config/app_constants.dart';
import 'package:donationist_app/core/routes/routes.dart';
import 'package:donationist_app/core/services/cache_service.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'core/routes/app_router.dart';
import 'core/theme/app_theme.dart';

class DonationApp extends StatelessWidget {
  const DonationApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ScreenUtilInit(
      designSize: const Size(375,812),
      builder:  (_ , child) => MaterialApp(
        theme: AppTheme.getAppTheme(0),
        initialRoute: chooseFirstScreenMethod(),
        onGenerateRoute: AppRouter.onGenerateRoutes,
        debugShowCheckedModeBanner: false,
      ),
    );
  }


  String chooseFirstScreenMethod()
  {
    return CacheService().getBool(key: AppConstants.onBoardingScreenIsSeen)==true?
    Routes.createAccountOrSignInScreen:Routes.onBoardingScreen;

  }
}
