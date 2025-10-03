

import 'package:flutter/material.dart';

import '../utils/app_colors.dart';

class AppTheme
{
  
  static ThemeData getAppTheme(int currentTheme)=>ThemeData(
    useMaterial3: true,
    colorScheme: ColorScheme.fromSeed(seedColor: AppColors.primaryColor),
    elevatedButtonTheme: _getElevatedButtonTheme(),
    inputDecorationTheme: _getInputDecorationTheme(currentTheme),
    fontFamily: 'Poppins',
    scaffoldBackgroundColor: AppColors.backgroundColors[currentTheme],
    textTheme: _getTextTheme()


    
  );

 static ElevatedButtonThemeData _getElevatedButtonTheme()
  {
    return ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        shadowColor: Colors.transparent,
        backgroundColor: AppColors.primaryColor,
        elevation: 0,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16),
        )
      )
    );

  }

  static InputDecorationTheme _getInputDecorationTheme(int themeValue)
  {
    return InputDecorationTheme(
      fillColor: AppColors.backgroundColors[themeValue],
      filled: true,
      hintStyle:_getTextTheme().labelMedium?.copyWith(
        color: AppColors.cC2C2C2
      ),
      enabledBorder: _buildOutlinedInputBorder(),
      focusedBorder: _buildOutlinedInputBorder(),
      errorBorder: _buildErrorBorder(),
      focusedErrorBorder: _buildErrorBorder(),
    );


  }

  static _buildOutlinedInputBorder()
  {
    return OutlineInputBorder(
      borderRadius: BorderRadius.circular(10),
      borderSide: BorderSide(
        color: AppColors.cC2C2C2,
        width: 1
      )
    );

  }

  static _buildErrorBorder()
  {
    return OutlineInputBorder(
    borderRadius: BorderRadius.circular(10),
      borderSide: BorderSide(
        color: Colors.red
      ),
    );

  }

  static TextTheme _getTextTheme()
  {
    return TextTheme(
      // === LARGE HEADINGS ===
      displayLarge: TextStyle(
        fontSize: 36, // "DONATIONIST" main title
        fontWeight: FontWeight.w700,
      ),
      displayMedium: TextStyle(
        fontSize: 24, // Large headings
        fontWeight: FontWeight.w700,
      ),
      displaySmall: TextStyle(
        fontSize: 26, // Medium headings
        fontWeight: FontWeight.w600,
      ),

      // === MEDIUM HEADINGS ===
      headlineLarge: TextStyle(
        fontSize: 22, // "Hi, Omar!", "Reset Password"
        fontWeight: FontWeight.w600,
      ),
      headlineMedium: TextStyle(
        fontSize: 20, // "Forget Password?", "Verification"
        fontWeight: FontWeight.w600,
      ),
      headlineSmall: TextStyle(
        fontSize: 18, // Sub headings
        fontWeight: FontWeight.w500,
      ),

      // === TITLES ===
      titleLarge: TextStyle(
        fontSize: 16, // Buttons, Card titles
        fontWeight: FontWeight.w600,
      ),
      titleMedium: TextStyle(
        fontSize: 14, // Section titles
        fontWeight: FontWeight.w500,
      ),
      titleSmall: TextStyle(
        fontSize: 12, // Small titles
        fontWeight: FontWeight.w400,
      ),

      // === BODY TEXT ===
      bodyLarge: TextStyle(
        fontSize: 17, // Main body text
        fontWeight: FontWeight.w400,
      ),
      bodyMedium: TextStyle(
        fontSize: 14, // Secondary text
        fontWeight: FontWeight.w400,
      ),
      bodySmall: TextStyle(
        fontSize: 12, // Small descriptions
        fontWeight: FontWeight.w400,
      ),

      // === LABELS ===
      labelLarge: TextStyle(
        fontSize: 16, // Large labels
        fontWeight: FontWeight.w500,
      ),
      labelMedium: TextStyle(
        fontSize: 14, // Form labels
        fontWeight: FontWeight.w500,
      ),
      labelSmall: TextStyle(
        fontSize: 12, // Small labels
        fontWeight: FontWeight.w500,
      ),
    );
  }
  
  
  
  
  
  
  
  
  
  
  
}