import 'package:flutter/material.dart';
import 'app_colors.dart';

class AppTextStyles {
  AppTextStyles._();

  static const heading1 = TextStyle(
    fontSize: 24,
    fontWeight: FontWeight.w700,
    color: AppColors.textPrimary,
    letterSpacing: -0.5,
  );

  static const heading2 = TextStyle(
    fontSize: 18,
    fontWeight: FontWeight.w600,
    color: AppColors.textPrimary,
    letterSpacing: -0.3,
  );

  static const heading3 = TextStyle(
    fontSize: 15,
    fontWeight: FontWeight.w600,
    color: AppColors.textPrimary,
  );

  static const body = TextStyle(
    fontSize: 14,
    fontWeight: FontWeight.w400,
    color: AppColors.textPrimary,
    height: 1.5,
  );

  static const bodySecondary = TextStyle(
    fontSize: 14,
    fontWeight: FontWeight.w400,
    color: AppColors.textSecondary,
    height: 1.5,
  );

  static const caption = TextStyle(
    fontSize: 12,
    fontWeight: FontWeight.w400,
    color: AppColors.textSecondary,
  );

  static const trophyBronze = TextStyle(
    fontSize: 12,
    fontWeight: FontWeight.w600,
    color: AppColors.bronze,
  );

  static const trophySilver = TextStyle(
    fontSize: 12,
    fontWeight: FontWeight.w600,
    color: AppColors.silver,
  );

  static const trophyGold = TextStyle(
    fontSize: 12,
    fontWeight: FontWeight.w600,
    color: AppColors.gold,
  );

  static const trophyPlatinum = TextStyle(
    fontSize: 12,
    fontWeight: FontWeight.w600,
    color: AppColors.platinum,
  );

  static const missable = TextStyle(
    fontSize: 12,
    fontWeight: FontWeight.w600,
    color: AppColors.missable,
  );
}
