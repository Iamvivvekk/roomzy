import 'package:flutter/material.dart';
import 'package:roomzy/core/config/theme/app_colors.dart';

final TextTheme customTextTheme = TextTheme(
  headlineLarge: TextStyle(
    fontWeight: FontWeight.w700,
    fontSize: 32,
    color: AppColors.black,
  ),
  headlineMedium: TextStyle(
    fontWeight: FontWeight.w400,
    fontSize: 28,
    color: AppColors.black,
  ),
  headlineSmall: TextStyle(
    fontWeight: FontWeight.w400,
    fontSize: 24,
    color: AppColors.black,
  ),

  bodySmall: TextStyle(
    fontWeight: FontWeight.w500,
    fontSize: 12,
    color: AppColors.black,
  ),
  bodyLarge: TextStyle(
    fontWeight: FontWeight.w500,
    fontSize: 16,
    color: AppColors.black,
  ),
  bodyMedium: TextStyle(
    fontWeight: FontWeight.w400,
    fontSize: 14,
    color: AppColors.black,
  ),

  labelLarge: TextStyle(
    fontWeight: FontWeight.w700,
    fontSize: 14,
    color: Colors.white,
  ),

  titleSmall: TextStyle(
    fontWeight: FontWeight.w500,
    fontSize: 14.0,
    color: AppColors.black,
  ),
  titleLarge: TextStyle(
    fontSize: 22.0,
    color: AppColors.black,
    letterSpacing: 0.5,
  ),
  titleMedium: TextStyle(
    fontSize: 16.0,
    fontWeight: FontWeight.w500,
    color: AppColors.black,
  ),
);
