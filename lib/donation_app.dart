import 'package:donationist_app/core/config/app_constants.dart';
import 'package:donationist_app/core/global_managers/localization_cubit/localization_cubit.dart';
import 'package:donationist_app/core/global_managers/theme_cubit/theme_cubit.dart';
import 'package:donationist_app/core/routes/routes.dart';
import 'package:donationist_app/core/services/cache_service.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_localizations/flutter_localizations.dart';


import 'core/localization/app_localization.dart';
import 'core/routes/app_router.dart';
import 'core/theme/app_theme.dart';

class DonationApp extends StatelessWidget {
  const DonationApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ScreenUtilInit(
      designSize: const Size(375, 812),
      builder: (_, child) =>
          MultiBlocProvider(
            providers:
            [
              BlocProvider(create: (context) => LocalizationCubit()),
              BlocProvider(create: (context) => ThemeCubit()),
            ],
            child: BlocBuilder<ThemeCubit,int>(
              builder: (context, themeState) {
                return BlocBuilder<LocalizationCubit, String>(
                  builder: (context, localizationState) {
                    return MaterialApp(
                      locale: Locale(CacheService().getString(key: AppConstants.currentAppLanguage)??localizationState),
                      localizationsDelegates: const
                      [
                        AppLocalizationDelegate(),
                        GlobalMaterialLocalizations.delegate,
                        GlobalWidgetsLocalizations.delegate,
                        GlobalCupertinoLocalizations.delegate,
                      ],
                      supportedLocales: AppLocalization.supportedLocales,
                      localeResolutionCallback: (deviceLocale,
                          supportedLocales) {
                        for (var locale in supportedLocales) {
                          if (deviceLocale != null &&
                              deviceLocale.languageCode == locale
                                  .languageCode) {
                            return deviceLocale;
                          }
                        }
                        return supportedLocales.first;
                      },
                      title: 'Donation App',
                      theme: AppTheme.getAppTheme(CacheService().getInt(key: AppConstants.currentAppTheme)??themeState),
                      initialRoute: chooseFirstScreenMethod(),
                      onGenerateRoute: AppRouter.onGenerateRoutes,
                      debugShowCheckedModeBanner: false,
                    );
                  },
                );
              },
            ),
          ),
    );
  }


  String chooseFirstScreenMethod() {
    return CacheService().getBool(key: AppConstants.onBoardingScreenIsSeen) == true ?
    Routes.createAccountOrSignInScreen : Routes.onBoardingScreen;
  }
}
