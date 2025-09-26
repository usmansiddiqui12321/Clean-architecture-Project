import 'dart:developer';
import 'dart:io';
import 'package:clean_architecture_project/Services/local_storage.dart';
import 'package:clean_architecture_project/resource/app_assets.dart';
import 'package:clean_architecture_project/resource/app_colors.dart';
import 'package:file_picker/file_picker.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';
// import 'package:share_plus/share_plus.dart';
import 'package:url_launcher/url_launcher.dart' as url_launcher;
import 'package:cached_network_image/cached_network_image.dart';
import 'dart:developer' as developer;

class Utils {
  // static deepLinkShare({required String type, required String postId}) {
  //   Share.share(
  //       'Hey! I found something amazing. Check this out: https://pley-production.web.app/refer/?type=$type&socialId=$postId');
  //   logSuccess(
  //       "Url: https://pley-production.web.app/refer/?type=$type&socialId=$postId");
  // }

  static bool enabled = kDebugMode;
  static String _getFormattedTime(DateTime dateTime) {
    final hour = dateTime.hour > 12
        ? dateTime.hour - 12
        : dateTime.hour == 0
        ? 12
        : dateTime.hour;
    final minute = dateTime.minute.toString().padLeft(2, '0');
    final second = dateTime.second.toString().padLeft(2, '0');
    final period = dateTime.hour >= 12 ? 'PM' : 'AM';
    return '$hour:$minute:$second $period';
  }

  static void logSuccess(
    String msg, {
    String? name,
    bool showTimestamp = true,
  }) {
    if (!enabled) return;

    final timestamp = showTimestamp
        ? "[${_getFormattedTime(DateTime.now())}] "
        : "";
    final emoji = "✅ ";
    final formattedMsg =
        "${LogColors.bold}${LogColors.green}$emoji$timestamp$msg${LogColors.reset}";

    String logName = "";
    if (name != null) {
      logName =
          "${LogColors.bgGreen}${LogColors.white} $name ${LogColors.reset}";
    }

    developer.log(formattedMsg, name: logName);
  }

  static void logError(
    String msg, {
    String? name,
    bool showTimestamp = true,
    bool isFatal = false,
  }) {
    if (!enabled) return;

    final timestamp = showTimestamp
        ? "[${_getFormattedTime(DateTime.now())}] "
        : "";
    final emoji = isFatal ? "💥 " : "❌ ";
    final color = isFatal ? LogColors.brightRed : LogColors.red;
    final formattedMsg =
        "${LogColors.bold}$color$emoji$timestamp$msg${LogColors.reset}";

    String logName = "";
    if (name != null) {
      final bgColor = isFatal ? LogColors.bgRed : "";
      logName = "$bgColor${LogColors.white} $name ${LogColors.reset}";
    }

    developer.log(formattedMsg, name: logName);
  }

  static void logInfo(String msg, {String? name, bool showTimestamp = true}) {
    if (!enabled) return;

    final timestamp = showTimestamp
        ? "[${_getFormattedTime(DateTime.now())}] "
        : "";
    final emoji = "ℹ️ ";
    final formattedMsg =
        "${LogColors.cyan}$emoji$timestamp$msg${LogColors.reset}";

    String logName = "";
    if (name != null) {
      logName =
          "${LogColors.bgBlue}${LogColors.white} $name ${LogColors.reset}";
    }

    developer.log(formattedMsg, name: logName);
  }

  // Additional fancy log methods while keeping original functions intact
  static void logWarning(
    String msg, {
    String? name,
    bool showTimestamp = true,
  }) {
    if (!enabled) return;

    final timestamp = showTimestamp
        ? "[${_getFormattedTime(DateTime.now())}] "
        : "";
    final emoji = "⚠️ ";
    final formattedMsg =
        "${LogColors.bold}${LogColors.yellow}$emoji$timestamp$msg${LogColors.reset}";

    String logName = "";
    if (name != null) {
      logName =
          "${LogColors.bgYellow}${LogColors.black} $name ${LogColors.reset}";
    }

    developer.log(formattedMsg, name: logName);
  }

  static void logDebug(String msg, {String? name, bool showTimestamp = true}) {
    if (!enabled) return;

    final timestamp = showTimestamp
        ? "[${_getFormattedTime(DateTime.now())}] "
        : "";
    final emoji = "🔍 ";
    final formattedMsg =
        "${LogColors.magenta}$emoji$timestamp$msg${LogColors.reset}";

    String logName = "";
    if (name != null) {
      logName = "${LogColors.brightMagenta} $name ${LogColors.reset}";
    }

    developer.log(formattedMsg, name: logName);
  }

  static Widget cacheImage(
    String url, {
    Color? imageColor,
    bool isCircular = false,
    double? radius,
    double? height,
    double? width,
    Color? borderColor,
    double? borderThickness,
    BoxFit fit = BoxFit.cover,
    Widget? customErrorWidget,
    Widget? customLoadingWidget,
  }) {
    logInfo("DEBUG: Loading cached image from URL: $url");

    // Validate URL
    if (url.isEmpty) {
      logInfo("DEBUG: Empty URL provided to cacheImage");
      return _buildPlaceholderContainer(
        isCircular: isCircular,
        radius: radius,
        height: height,
        width: width,
        borderColor: borderColor,
        borderThickness: borderThickness,
        child:
            customErrorWidget ??
            const Icon(Icons.broken_image, color: Colors.white54),
      );
    }

    try {
      return CachedNetworkImage(
        height: height,
        width: width,
        imageUrl: url,
        color: imageColor,

        fit: fit,
        fadeInDuration: const Duration(milliseconds: 300),
        fadeOutDuration: const Duration(milliseconds: 300),
        imageBuilder: (context, imageProvider) {
          logInfo("DEBUG: Successfully built image from $url");
          return Container(
            height: height,
            width: width,
            decoration: BoxDecoration(
              shape: isCircular ? BoxShape.circle : BoxShape.rectangle,
              image: DecorationImage(image: imageProvider, fit: fit),
              borderRadius: isCircular
                  ? null
                  : BorderRadius.circular(radius ?? 0),
              border: Border.all(
                color: borderColor ?? Colors.transparent,
                width: borderThickness ?? 0,
              ),
            ),
          );
        },
        placeholder: (context, url) {
          logInfo("DEBUG: Showing placeholder for $url");
          return _buildPlaceholderContainer(
            isCircular: isCircular,
            radius: radius,
            height: height,
            width: width,
            borderColor: borderColor,
            borderThickness: borderThickness,
            child:
                customLoadingWidget ??
                const Center(
                  child: SizedBox(
                    height: 20,
                    width: 20,
                    child: CircularProgressIndicator(
                      strokeWidth: 2,
                      valueColor: AlwaysStoppedAnimation<Color>(Colors.white54),
                    ),
                  ),
                ),
          );
        },
        errorWidget: (context, url, error) {
          logInfo("DEBUG: Error loading image from $url: $error");
          return _buildPlaceholderContainer(
            isCircular: isCircular,
            radius: radius,
            height: height,
            width: width,
            borderColor: borderColor,
            borderThickness: borderThickness,
            child:
                customErrorWidget ??
                const Icon(Icons.broken_image, color: Colors.white54),
          );
        },
      );
    } catch (e) {
      logInfo("DEBUG: Exception in cacheImage: $e");
      return _buildPlaceholderContainer(
        isCircular: isCircular,
        radius: radius,
        height: height,
        width: width,
        borderColor: borderColor,
        borderThickness: borderThickness,
        child:
            customErrorWidget ?? const Icon(Icons.error, color: Colors.white54),
      );
    }
  }

  // Helper method to avoid code duplication
  static Widget _buildPlaceholderContainer({
    required bool isCircular,
    double? radius,
    double? height,
    double? width,
    Color? borderColor,
    double? borderThickness,
    Widget? child,
  }) {
    return Container(
      height: height,
      width: width,
      decoration: BoxDecoration(
        color: Colors.grey.shade300,
        shape: isCircular ? BoxShape.circle : BoxShape.rectangle,
        borderRadius: isCircular ? null : BorderRadius.circular(radius ?? 0),
        border: Border.all(
          color: borderColor ?? Colors.transparent,
          width: borderThickness ?? 0,
        ),
      ),
      child: child,
    );
  }

  static Widget showEmptyError({
    required String title,
    required String subtitle,
  }) {
    return Padding(
      padding: EdgeInsets.all(16.r),
      child: Container(
        width: double.infinity,
        decoration: BoxDecoration(
          color: const Color(0xff2C2918),
          borderRadius: BorderRadius.circular(12.r),
          border: Border.all(color: const Color(0xffFFDD31), width: 2),
        ),
        padding: EdgeInsets.all(16.r),
        child: Column(
          children: [
            Icon(Icons.error, color: Colors.white, size: 40),
            10.h.verticalSpace,
            Text(
              title,
              style: TextStyle(
                fontSize: 18.sp,
                color: Colors.white,
                fontWeight: FontWeight.bold,
              ),
            ),
            5.h.verticalSpace,
            Text(
              subtitle,
              style: TextStyle(fontSize: 15.sp, color: const Color(0xffFFDD31)),
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }

  static Future firstTimeSetup({
    required Function() onFirstTime,
    required Function() onNotFirstTime,
  }) async {
    try {
      bool? isFirstTime = LocalStorage.readJson(key: lsk.isFirstTime);

      logSuccess('Read isFirstTime value from local storage: $isFirstTime');

      if (isFirstTime == null) {
        logSuccess('First time setup logic is executed.');
        onFirstTime();
        LocalStorage.saveJson(key: lsk.isFirstTime, value: false);

        bool? updatedValue = LocalStorage.readJson(key: lsk.isFirstTime);
        logSuccess(
          'Updated isFirstTime value in local storage to $updatedValue.',
        );
      } else {
        logSuccess('Non-first-time setup logic is executed.');
        onNotFirstTime();
      }
    } catch (e) {
      logError('An error occurred in firstTimeSetup: $e');
    }
  }

  static Future<void> pickMultipleImages(
    BuildContext context, {
    required void Function(List<File>) onImagesSelected,
    int limit = 5,
  }) async {
    try {
      if (limit <= 0) {
        toastMessage('Limit must be greater than 0');
        return;
      }

      final FilePickerResult? result = await FilePicker.platform.pickFiles(
        allowMultiple: true,
        type: FileType.custom,
        allowedExtensions: ['jpg', 'jpeg', 'png', 'heic'],
      );

      if (result == null || result.files.isEmpty) {
        toastMessage('No images selected');
        return;
      }

      final List<File> validFiles = [];
      final int maxFileSize = 5 * 1024 * 1024; // 5MB

      for (final file in result.files.take(limit)) {
        if (file.path != null) {
          final File currentFile = File(file.path!);
          final int fileSize = await currentFile.length();

          if (fileSize <= maxFileSize) {
            validFiles.add(currentFile);
          } else {
            toastMessage('File ${file.name} exceeds 5MB');
          }
        }
      }

      if (result.files.length > limit) {
        toastMessage('Only first $limit images were processed');
      }

      if (validFiles.isNotEmpty) {
        onImagesSelected(validFiles);
      }
    } catch (e) {
      toastMessage('Error selecting images');
      logInfo('Error in selectMultipleImages: $e');
    }
  }

  static selectImagePickerTypeModal({
    required BuildContext context,
    required Function(List<PlatformFile>) onFileSelected,
  }) {
    showModalBottomSheet(
      context: context,
      builder: (BuildContext context) {
        return Container(
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.only(
              topLeft: Radius.circular(25.r),
              topRight: Radius.circular(25.r),
            ),
          ),
          padding: const EdgeInsets.all(16.0),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: <Widget>[
              ListTile(
                leading: const Icon(Icons.camera),
                title: const Text('Camera'),
                onTap: () async {
                  Get.close(1);

                  final XFile? result = await ImagePicker().pickImage(
                    source: ImageSource.camera,
                  );

                  if (result != null) {
                    File file = File(result.path);
                    PlatformFile platformFile = PlatformFile(
                      path: result.path,
                      name: file.path.split('/').last,
                      size: await file.length(),
                      bytes: await file.readAsBytes(),
                    );

                    int sizeInBytes = platformFile.size;
                    double sizeInMb = sizeInBytes / (1024 * 1024);

                    if (sizeInMb < 100) {
                      // Use the callback to pass the selected file back to the parent
                      onFileSelected([platformFile]);
                      log(
                        "Selected File List from Camera ${File(platformFile.path!)}",
                      );
                    } else {
                      Get.snackbar("Error", 'Captured image is too large');
                    }
                  } else {
                    Get.snackbar("Error", "No image selected");
                  }
                },
              ),
              ListTile(
                leading: const Icon(Icons.photo_library),
                title: const Text('Gallery'),
                onTap: () async {
                  Get.close(1);
                  pickFile(onFileSelected: onFileSelected);
                },
              ),
            ],
          ),
        );
      },
    );
  }

  static Future<void> pickSingleImage({
    required ImageSource source,
    required Function(PlatformFile) onFileSelected,
  }) async {
    ImagePicker picker = ImagePicker();
    File? selectedFile;
    try {
      final XFile? pickedFile = await picker.pickImage(source: source);
      if (pickedFile != null) {
        selectedFile = File(pickedFile.path);
        PlatformFile platformFile = PlatformFile(
          path: pickedFile.path,
          name: pickedFile.name,
          size: await selectedFile.length(),
          bytes: await selectedFile.readAsBytes(),
        );
        onFileSelected(platformFile);
      }
    } catch (e) {
      logInfo("Error picking image: $e");
    }
  }

  static pickFile({
    required Function(List<PlatformFile>) onFileSelected,
    bool allowVideo = false,
  }) async {
    try {
      FilePickerResult? result;

      if (Platform.isIOS) {
        result = await FilePicker.platform.pickFiles(
          compressionQuality: 80,
          type: FileType.media,
        );
      } else {
        result = await FilePicker.platform.pickFiles(
          compressionQuality: 80,
          type: FileType.custom,
          allowedExtensions: allowVideo
              ? ['mp4', 'png', 'jpeg', 'jpg']
              : ['png', 'jpeg', 'jpg'],
        );
      }

      if (result != null) {
        List<PlatformFile> newFiles = [];

        for (var element in result.files) {
          int sizeInBytes = element.size;
          double sizeInMb = sizeInBytes / (1024 * 1024);
          if (sizeInMb < 100) {
            newFiles.add(element);
            log("Selected File List ${File(element.path!)}");
          } else {
            Get.snackbar("Error", 'Selected file is too large');
          }
        }

        // Use the callback to pass the new files back to the parent
        onFileSelected(newFiles);
      }
    } catch (e) {
      logInfo(e.toString());
    }
  }

  static successBar(String message) {
    return Get.snackbar(
      "Success",
      snackPosition: SnackPosition.TOP,
      message,
      backgroundColor: Colors.green,
      colorText: Colors.white,
    );
  }

  static errorBar(String message) {
    return Get.snackbar(
      "Error",
      snackPosition: SnackPosition.TOP,
      message,
      backgroundColor: Colors.red,
      colorText: Colors.white,
      margin: EdgeInsets.only(bottom: 10.h),
    );
  }

  // getAddressFromLatLng(lat, long) async {
  //   double longitudee = long;
  //   double latitudee = lat;
  //   final placemarks = await placemarkFromCoordinates(latitudee, longitudee);
  //   if (placemarks.isNotEmpty) {
  //     final placemark = placemarks[0];
  //     String completeAddress =
  //         '${placemark.street},${placemark.subLocality},${placemark.locality}, ${placemark.administrativeArea}  ${placemark.country}';

  //     if (kDebugMode) {
  //       logInfo('Locationnnnn is $completeAddress');
  //     }
  //     return completeAddress;
  //   }
  //   return "Unable to get address";
  // }

  static selectDate(
    BuildContext context, {
    required Function(DateTime) onDateSelected,
    DateTime? initialDate,
    DateTime? firstDate,
    DateTime? lastDate,
  }) async {
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: initialDate,
      firstDate: firstDate ?? DateTime(1900),
      lastDate: lastDate ?? DateTime(2040),
      builder: (context, child) {
        return Theme(
          data: ThemeData.light().copyWith(
            colorScheme: ColorScheme.light(
              primary: AppColors.blueColor, // Header & selected date color
              onPrimary: AppColors.whitecolor, // Header text color
              onSurface: Colors.black, // Calendar day text color
            ),
            dialogTheme: DialogThemeData(backgroundColor: Colors.transparent),
            datePickerTheme: DatePickerThemeData(
              backgroundColor: AppColors.whitecolor,
            ),
            textButtonTheme: TextButtonThemeData(
              style: ButtonStyle(
                foregroundColor: WidgetStateProperty.all(
                  AppColors.blueColor,
                ), // OK & Cancel button color
              ),
            ),
          ),
          child: child!,
        );
      },
    );
    if (picked != null) {
      onDateSelected(picked);
    }
  }

  static selectTime(
    BuildContext context, {
    required Function(DateTime) onTimeSelected,
    TimeOfDay? initialTime,
  }) async {
    final TimeOfDay? pickedTime = await showTimePicker(
      context: context,
      initialTime: initialTime ?? TimeOfDay.now(),
    );

    if (pickedTime != null) {
      // Construct a DateTime object with the current date and selected time
      final DateTime selectedTime = DateTime(
        DateTime.now().year,
        DateTime.now().month,
        DateTime.now().day,
        pickedTime.hour,
        pickedTime.minute,
      );

      // Trigger the callback with the selected time
      onTimeSelected(selectedTime);
    }
  }

  static void fieldFocusChange(
    BuildContext context,
    FocusNode current,
    FocusNode nextFocus,
  ) {
    current.unfocus();
    FocusScope.of(context).requestFocus(nextFocus);
  }

  //! fluttertoast:
  static void toastMessage(
    String message, {
    BuildContext? context,
    Duration? duration,
    ToastGravity gravity = ToastGravity.BOTTOM,
    Color? backgroundColor,
    Color textColor = Colors.white,
    double fontSize = 14.0,
  }) {
    print("DEBUG: Showing toast message: $message");

    try {
      Fluttertoast.showToast(
        msg: message,
        toastLength: Toast.LENGTH_SHORT,
        gravity: gravity,
        timeInSecForIosWeb: duration?.inSeconds ?? 2,
        backgroundColor: backgroundColor ?? Colors.grey.shade900,
        textColor: textColor,
        fontSize: fontSize,
      );
      print("DEBUG: Toast message displayed successfully");
    } catch (e, stackTrace) {
      print("DEBUG: Error showing toast: $e");
      print("DEBUG: Stack trace: $stackTrace");
    }
  }

  static toastMessageWithButton({
    required String message,
    required BuildContext? context,
    required Function() onTap,
  }) {
    if (context != null) {
      FToast toast = FToast();
      toast.init(context);
      toast.removeCustomToast();
      toast.showToast(
        child: Container(
          constraints: BoxConstraints(maxWidth: Get.height * 0.8),
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
          decoration: BoxDecoration(
            color: Colors.grey.shade900,
            borderRadius: BorderRadius.circular(24),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              SvgPicture.asset(AppAssets.applogo, height: 25.h),
              10.horizontalSpace,
              Flexible(
                child: Text(
                  message,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(color: Colors.white),
                ),
              ),
              100.w.horizontalSpace,
              GestureDetector(
                onTap: onTap,
                child: const Text(
                  "Undo",
                  style: TextStyle(color: Colors.white),
                ),
              ),
            ],
          ),
        ),
      );
    }
  }

  static showSnack(String msg, BuildContext context) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(msg),
        behavior: SnackBarBehavior.floating, //! For Bottom
      ),
    );
  }

  static showLoaderAlert(BuildContext context, {Color? color}) {
    Get.dialog(
      Center(
        child: CircularProgressIndicator(color: color ?? const Color(0xff114BB7)),
      ),
    );
  }

  static closeShowLoaderAlert(BuildContext context) {
    Navigator.of(context, rootNavigator: true).pop();
  }

  static showLoading({double height = 25, double width = 25, Color? color}) {
    return Center(
      child: SizedBox(
        width: width,
        height: height,
        child: Center(
          child: CircularProgressIndicator(
            color: color ?? AppColors.blueColor,
            strokeWidth: 2.w,
          ),
        ),
      ),
    );
  }

  static closeKeyBoard(context) {
    FocusScope.of(context).unfocus();
  }

  static Future<void> openDialer({required String number}) async {
    final Uri uri = Uri(scheme: 'tel', path: number);
    if (await url_launcher.canLaunchUrl(uri)) {
      await url_launcher.launchUrl(uri);
    }
  }

  static NoSpecialCharAndEmojiTextInputFormatter noEmojiInputFormatter() {
    return NoSpecialCharAndEmojiTextInputFormatter();
  }

  static Future<void> launchUrl({required String url}) async {
    await url_launcher.launchUrl(
      Uri.parse(url),
      mode: url_launcher.LaunchMode.externalApplication,
    );
  }

  static Future<void> internalLaunchUrl({required String url}) async {
    await url_launcher.launchUrl(
      Uri.parse(url),
      mode: url_launcher.LaunchMode.inAppWebView,
    );
  }
}

class NoSpecialCharAndEmojiTextInputFormatter extends TextInputFormatter {
  @override
  TextEditingValue formatEditUpdate(
    TextEditingValue oldValue,
    TextEditingValue newValue,
  ) {
    final regex = RegExp(
      r'[^\w\s]', // This will remove anything that is not a word character or whitespace
      unicode: true,
    );

    final emojiRegExp = RegExp(
      // Match any emoji
      r'[\u{1F600}-\u{1F64F}\u{1F300}-\u{1F5FF}\u{1F680}-\u{1F6FF}\u{1F700}-\u{1F77F}\u{1F780}-\u{1F7FF}\u{1F800}-\u{1F8FF}\u{1F900}-\u{1F9FF}\u{1FA00}-\u{1FA6F}\u{1FA70}-\u{1FAFF}\u{2600}-\u{26FF}\u{2700}-\u{27BF}\u{2300}-\u{23FF}\u{2B50}\u{1F004}-\u{1F0CF}\u{2B06}\u{2934}\u{2935}\u{25AA}-\u{25AB}\u{25FE}\u{2B1B}\u{2B1C}\u{25FD}\u{25FB}\u{2614}\u{2615}\u{260E}\u{231A}\u{23E9}-\u{23EC}\u{23F0}\u{23F3}\u{25AA}-\u{25AB}\u{1F004}\u{1F0CF}]',
      unicode: true,
    );

    // Replace both emojis and special characters
    String newText = newValue.text.replaceAll(emojiRegExp, '');
    newText = newText.replaceAll(regex, '');

    return TextEditingValue(text: newText, selection: newValue.selection);
  }
}

extension ColorExtensions on Color {
  /// Returns a new color with the specified opacity (alpha) value,
  /// using the new `withValues` method which avoids precision loss.
  ///
  /// [opacity] should be a normalized value between 0.0 (fully transparent)
  /// and 1.0 (fully opaque).
  Color resolveOpacityFactor(double opacity) {
    return withValues(alpha: opacity);
  }
}

class LogColors {
  // Basic colors
  static const String reset = '\x1B[0m';
  static const String black = '\x1B[30m';
  static const String red = '\x1B[31m';
  static const String green = '\x1B[32m';
  static const String yellow = '\x1B[33m';
  static const String blue = '\x1B[34m';
  static const String magenta = '\x1B[35m';
  static const String cyan = '\x1B[36m';
  static const String white = '\x1B[37m';

  // Bright colors
  static const String brightRed = '\x1B[91m';
  static const String brightGreen = '\x1B[92m';
  static const String brightYellow = '\x1B[93m';
  static const String brightBlue = '\x1B[94m';
  static const String brightMagenta = '\x1B[95m';
  static const String brightCyan = '\x1B[96m';
  static const String brightWhite = '\x1B[97m';

  // Background colors
  static const String bgRed = '\x1B[41m';
  static const String bgGreen = '\x1B[42m';
  static const String bgYellow = '\x1B[43m';
  static const String bgBlue = '\x1B[44m';

  // Text styles
  static const String bold = '\x1B[1m';
  static const String italic = '\x1B[3m';
  static const String underline = '\x1B[4m';
}
