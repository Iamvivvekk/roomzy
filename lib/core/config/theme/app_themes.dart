import 'package:flutter/material.dart';
import 'package:roomzy/core/config/theme/app_colors.dart';

class AppThemes {
  AppThemes._();
  static final lightTheme = ThemeData(
    brightness: Brightness.light,
    primaryColor: AppColors.primary,
    scaffoldBackgroundColor: AppColors.lightBackground,
    fontFamily: "Lato",
    appBarTheme: AppBarTheme(surfaceTintColor: AppColors.lightBackground),
    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        splashFactory: NoSplash.splashFactory,

        elevation: 0,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(30)),
        backgroundColor: AppColors.primary,
        foregroundColor: AppColors.white,
        textStyle: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
      ),
    ),
    inputDecorationTheme: InputDecorationTheme(
      contentPadding: EdgeInsets.symmetric(horizontal: 18, vertical: 22),
      border: _border(),
      enabledBorder: _border(),
      errorBorder: _border(borderColor: AppColors.black),
      focusedBorder: _border(borderColor: AppColors.primary),
    ),
    tabBarTheme: TabBarThemeData(
      dividerColor: AppColors.transparent,
      dividerHeight: 6,
      indicatorSize: TabBarIndicatorSize.label,
      indicatorColor: AppColors.primary,
      splashFactory: NoSplash.splashFactory,
      labelStyle: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
      unselectedLabelStyle: TextStyle(
        fontSize: 16,
        fontWeight: FontWeight.w600,
      ),
      unselectedLabelColor: AppColors.lUnselectedLabel,
      labelColor: AppColors.lSelectedLabel,
    ),
    sliderTheme: SliderThemeData(
      activeTrackColor: AppColors.dUnselectedLabel,
      inactiveTrackColor: AppColors.dSelectedLabel.withAlpha(160),
      thumbColor: AppColors.lSelectedLabel.withAlpha(210),

      padding: EdgeInsets.symmetric(horizontal: 16),
      // minThumbSeparation: 3,
    ),
  );

  static final darkTheme = ThemeData(
    brightness: Brightness.dark,
    primaryColor: AppColors.primary,
    scaffoldBackgroundColor: AppColors.darkBackground,
    fontFamily: "Lato",

    appBarTheme: AppBarTheme(surfaceTintColor: AppColors.transparent),

    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        splashFactory: NoSplash.splashFactory,

        elevation: 0,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(30)),
        backgroundColor: AppColors.primary,
        foregroundColor: AppColors.grey,
        textStyle: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
      ),
    ),
    inputDecorationTheme: InputDecorationTheme(
      contentPadding: EdgeInsets.symmetric(horizontal: 18, vertical: 22),
      border: _border(),
      enabledBorder: _border(),
      errorBorder: _border(borderColor: AppColors.error),
      focusedBorder: _border(borderColor: AppColors.primary),
    ),

    tabBarTheme: TabBarThemeData(
      dividerColor: AppColors.transparent,
      dividerHeight: 6,
      indicatorSize: TabBarIndicatorSize.label,
      indicatorColor: AppColors.primary,
      splashFactory: NoSplash.splashFactory,
      labelStyle: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
      unselectedLabelStyle: TextStyle(
        fontSize: 16,
        fontWeight: FontWeight.w600,
      ),
      unselectedLabelColor: AppColors.dUnselectedLabel,
      labelColor: AppColors.dSelectedLabel,
    ),
    sliderTheme: SliderThemeData(
      thumbColor: AppColors.dSelectedLabel.withAlpha(210),
      activeTrackColor: AppColors.lUnselectedLabel,
      inactiveTrackColor: Color(0xAA646464),
      trackHeight: 4,
    ),
  );

  // methods
  static OutlineInputBorder _border({Color? borderColor}) {
    return OutlineInputBorder(
      borderRadius: BorderRadius.circular(30),
      borderSide: BorderSide(
        color: borderColor ?? AppColors.lPrimaryText.withAlpha(90),
        width: 2,
      ),
    );
  }
}
