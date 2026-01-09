import 'package:flutter/material.dart';
import 'package:roomzy/core/config/theme/app_colors.dart';

void showSnackbar(BuildContext context, String content) =>
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(
        SnackBar(
          content: Text(
            content,
            style: Theme.of(context).textTheme.titleSmall?.copyWith(
              fontWeight: FontWeight.w600,
              color: Theme.brightnessOf(context) == Brightness.dark
                  ? AppColors.white
                  : AppColors.black,
            ),
          ),
          backgroundColor: Theme.brightnessOf(context) == Brightness.light
              ? AppColors.white
              : AppColors.black,
        ),
      );
