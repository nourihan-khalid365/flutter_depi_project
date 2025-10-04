import 'package:flutter/material.dart';
import 'package:flutter_application_projectdepi1/theme/app_colors.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class AppTextStyles {
  static TextStyle get heading => TextStyle(
        fontSize: 24.sp,
        fontWeight: FontWeight.bold,
        color: AppColors.darkGrey,
      );

  static TextStyle get subtitle => TextStyle(
        fontSize: 16.sp,
        color: AppColors.lightGrey,
      );

  static TextStyle get label => TextStyle(
        fontSize: 14.sp,
        fontWeight: FontWeight.w500,
        color: AppColors.darkGrey,
      );

  static TextStyle get inputText => TextStyle(
        fontSize: 16.sp,
        color: AppColors.darkGrey,
      );

  static TextStyle get hint => TextStyle(
        fontSize: 14.sp,
        color: AppColors.lightGrey,
      );

  // ✅ الجديد
  static TextStyle get body => TextStyle(
        fontSize: 14.sp,
        color: AppColors.darkGrey,
      );

  static TextStyle get title => TextStyle(
        fontFamily: 'Quicksand',
        fontSize: 24.sp,
        fontWeight: FontWeight.w700, // Bold
        height: 26 / 24, // line-height ÷ font-size
        letterSpacing: 0,
        color: Colors.green, // أو AppColors.primaryGreen لو عندك
      );
}
