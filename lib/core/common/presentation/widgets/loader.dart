import 'package:flutter/material.dart';
import 'package:roomzy/core/config/theme/app_colors.dart';

class Loader extends StatelessWidget {
  const Loader({super.key, this.color, this.strokeWidth});
  final Color? color;
  final double? strokeWidth;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 22,
      width: 22,
      child: CircularProgressIndicator(
        strokeWidth: strokeWidth ?? 2,
        color: color ?? AppColors.primary,
      ),
    );
  }
}
