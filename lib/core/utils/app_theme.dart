import 'package:flutter/material.dart';
import 'app_colors.dart';
import 'app_style.dart';

class AppTheme {
  static final ThemeData lightTheme = ThemeData(
    brightness: Brightness.light,
    scaffoldBackgroundColor: AppColors.lightBgColor,
    primaryColor: AppColors.mainLightColor,
    dividerColor: AppColors.strokeWhiteColor,
    highlightColor: AppColors.whiteColor,
    bottomNavigationBarTheme: BottomNavigationBarThemeData(
      backgroundColor: AppColors.whiteColor,
      selectedItemColor: AppColors.mainLightColor,
      unselectedItemColor: AppColors.lightGreyColor,
      selectedLabelStyle: AppStyles.regular14MainLightColor,
      unselectedLabelStyle: AppStyles.regular14Grey
    ),
    floatingActionButtonTheme: FloatingActionButtonThemeData(
      backgroundColor: AppColors.mainLightColor,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(40)
      )
    ),
    textTheme: TextTheme(
      headlineLarge: AppStyles.semi20Black,
      headlineMedium: AppStyles.medium16Black,
      bodyLarge: AppStyles.regular14Grey,
      headlineSmall: AppStyles.semi24MainLightColor,
      labelMedium: AppStyles.medium16MainColor,
      labelSmall: AppStyles.medium18MainColor,
      labelLarge: AppStyles.semi14MainLightColor,
      bodyMedium: AppStyles.semi16MainLightColor,
      bodySmall: AppStyles.medium14Black,
      titleLarge: AppStyles.regular14MainLightColor,
      titleMedium: AppStyles.medium20BlackColor,
      titleSmall: AppStyles.medium18Black,
    ),
  );

  static final ThemeData darkTheme = ThemeData(
    brightness: Brightness.dark,
    scaffoldBackgroundColor: AppColors.darkBgColor,
    primaryColor: AppColors.mainDarkColor,
    dividerColor: AppColors.mainLightColor,
    highlightColor: AppColors.darkInputColor,
    bottomNavigationBarTheme: BottomNavigationBarThemeData(
        backgroundColor: AppColors.darkBgColor,
        selectedItemColor: AppColors.mainDarkColor,
        unselectedItemColor: AppColors.lightGreyColor,
        selectedLabelStyle: AppStyles.regular14MainDarkColor,
        unselectedLabelStyle: AppStyles.regular14Grey
    ),
    floatingActionButtonTheme: FloatingActionButtonThemeData(
        backgroundColor: AppColors.mainDarkColor,
        shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(40)
        )
    ),
    textTheme: TextTheme(
      headlineLarge: AppStyles.semi20White,
      headlineMedium: AppStyles.medium16White,
      bodyLarge: AppStyles.regular14WhiteDarkColor,
      headlineSmall: AppStyles.semi24White,
      labelMedium: AppStyles.medium16MainColor,
      labelSmall: AppStyles.medium18MainColor,
      labelLarge: AppStyles.semi14MainDarkColor,
      bodyMedium: AppStyles.semi16MainDark,
      bodySmall: AppStyles.medium14Black,
      titleLarge: AppStyles.regular14MainDarkColor,
      titleMedium: AppStyles.medium20BlackColor,
      titleSmall: AppStyles.medium18Black,
    ),
  );
}