import 'package:clean_architecture_project/resource/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class CustomThemeData {
  static ThemeData customTheme() {
    return ThemeData(
      scaffoldBackgroundColor: Colors.white,
      switchTheme: SwitchThemeData(
        thumbColor: WidgetStateProperty.resolveWith<Color>((states) {
          if (states.contains(WidgetState.selected)) {
            return AppColors.whitecolor;
          } else {
            return AppColors.blueColor;
          }
        }),
        trackColor: WidgetStateProperty.resolveWith<Color>((states) {
          if (states.contains(WidgetState.selected)) {
            return AppColors.blueColor.withOpacity(0.5);
          } else {
            return AppColors.whitecolor.withOpacity(0.5);
          }
        }),
      ),
      bottomSheetTheme:
          const BottomSheetThemeData(backgroundColor: Colors.transparent),
      useMaterial3: true,
      fontFamily: "Margita personal use",
      textSelectionTheme: TextSelectionThemeData(
        cursorColor: AppColors.dimgraycolor,
      ),
      colorScheme: ColorScheme.fromSeed(
        seedColor: AppColors.redcolor.withOpacity(.5.r),
      ),
      timePickerTheme: TimePickerThemeData(
        backgroundColor: AppColors.whitecolor,
        hourMinuteShape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(8),
          side: BorderSide(color: AppColors.blueColor, width: 1),
        ),
        dayPeriodShape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(8),
          side: BorderSide(color: AppColors.blueColor, width: 1),
        ),
        dayPeriodColor: WidgetStateColor.resolveWith((states) =>
            states.contains(WidgetState.selected)
                ? AppColors.blueColor
                : AppColors.whitecolor),
        dayPeriodTextColor: WidgetStateColor.resolveWith((states) =>
            states.contains(WidgetState.selected)
                ? AppColors.whitecolor
                : AppColors.blueColor),
        hourMinuteColor: WidgetStateColor.resolveWith((states) =>
            states.contains(WidgetState.selected)
                ? AppColors.blueColor
                : AppColors.whitecolor),
        hourMinuteTextColor: WidgetStateColor.resolveWith(
          (states) => states.contains(WidgetState.selected)
              ? AppColors.whitecolor
              : AppColors.blueColor,
        ), //! Unselected Side of Hour and Minute Including ":"
        dialHandColor: AppColors.blueColor,
        dialBackgroundColor: AppColors.blueColor.withOpacity(0.1),
        hourMinuteTextStyle: TextStyle(
          fontSize: 50.r,
          fontWeight: FontWeight.bold,
        ), //! Unselected Side of Hour and Minute Including ":"
        dayPeriodTextStyle: const TextStyle(
          fontSize: 14,
          color: Colors.red,
          fontWeight: FontWeight.bold,
        ),
        helpTextStyle: TextStyle(
          fontSize: 12,
          fontWeight: FontWeight.bold,
          color: AppColors.blueColor, //! Select Time
        ),
        inputDecorationTheme: InputDecorationTheme(
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(8),
            borderSide: BorderSide(color: AppColors.blueColor),
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(8),
            borderSide: BorderSide(color: AppColors.blueColor, width: 2),
          ),
        ),
        cancelButtonStyle: ButtonStyle(
          backgroundColor: WidgetStateProperty.all<Color>(AppColors.blueColor),
          foregroundColor: WidgetStateProperty.all<Color>(AppColors.whitecolor),
        ),
        confirmButtonStyle: ButtonStyle(
          backgroundColor: WidgetStateProperty.all<Color>(AppColors.blueColor),
          foregroundColor: WidgetStateProperty.all<Color>(AppColors.whitecolor),
        ),
        entryModeIconColor: AppColors.blueColor,
      ),
      appBarTheme: const AppBarTheme(
          surfaceTintColor: Colors.transparent, backgroundColor: Colors.white),
    );
  }
}
