import 'package:clean_architecture_project/resource/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class AppTextstyle {
  //Text Display Large
  static TextStyle get displayLarge => TextStyle(fontSize: 24.sp, fontWeight: FontWeight.w600, color: AppColors.blackColor);

  //Text Display Small
  static TextStyle get displaysmall => TextStyle(
        fontSize: 14.sp,
        fontWeight: FontWeight.w400,
        color: AppColors.blackColor,
      );

  //Text Display XtraSmall
  static TextStyle get displaysmaller => TextStyle(
        fontSize: 12.sp,
        fontWeight: FontWeight.w600,
        color: AppColors.blackColor,
      );

  //Text Display XtraSmall
  static TextStyle get displaysmallergrey => TextStyle(
        fontSize: 12.sp,
        fontWeight: FontWeight.w400,
        color: AppColors.blackColor,
      );

  //Text Display SmallBold
  static TextStyle get displaysmallbold => TextStyle(
        fontSize: 14.sp,
        fontWeight: FontWeight.bold,
        color: AppColors.blackColor,
      );

  //Text Display GraySmall
  static TextStyle get displaysmallgray => TextStyle(
        fontSize: 14.sp,
        fontWeight: FontWeight.w400,
        color: AppColors.lightgraycolor,
      );

  //Text Display Normal
  static TextStyle get displaynormal => TextStyle(
        fontSize: 32.sp,
        fontWeight: FontWeight.w400,
        color: AppColors.blackColor,
      );

  //Text Display AppBarNormal

  static TextStyle get displayappbar => TextStyle(
        fontSize: 18.sp,
        fontWeight: FontWeight.w600,
        color: AppColors.blackColor,
      );

  //Text Display AppBarTitle
  static TextStyle get displaytitle => TextStyle(
        fontSize: 16.sp,
        fontWeight: FontWeight.w400,
        color: AppColors.whitecolor,
      );

  //Text Display AppBarTitle
  static TextStyle get displaytitleblue => TextStyle(
        fontSize: 16.sp,
        fontWeight: FontWeight.w400,
        color: AppColors.blueColor,
      );

  //Text Display Settings
  static TextStyle get displaysettings => TextStyle(
        fontSize: 16.sp,
        fontWeight: FontWeight.w400,
        color: AppColors.blackColor,
      );
}
