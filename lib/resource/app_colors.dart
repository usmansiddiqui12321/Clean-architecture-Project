import 'package:flutter/material.dart';

class AppColors {
  static Color whitecolor = fromHex('#FFFFFF');
  static Color blueColor = fromHex('#114BB7');
  static Color titlecolor = fromHex('#FF00001A');
  static Color greencolor = fromHex('#2BB673');
  static Color darkgrayColor = fromHex('#424753');
  static Color blackColor = fromHex('#000000');
  static Color graycolor = fromHex('#C1C1C1');
  static Color lightgraycolor = fromHex('#777777');
  static Color dimgraycolor = fromHex('#BBCCF5');
  static Color redcolor = fromHex('#E21726');

  //
  static Color fromHex(String hexString) {
    final buffer = StringBuffer();
    if (hexString.length == 6 || hexString.length == 7) buffer.write('ff');
    buffer.write(hexString.replaceFirst('#', ''));
    return Color(int.parse(buffer.toString(), radix: 16));
  }
}
