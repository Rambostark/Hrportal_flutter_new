import 'package:flutter/material.dart';
import 'package:get/get.dart';

class AppImage {
  static const String splash = 'assets/images/splash.gif';
  static const String logo = 'assets/images/logo_truewaves.png';
  static const String loginBg = 'assets/images/login_bgimg.png';
}

// class Get {
//   static double height = Get.height;
//   static double width = Get.width;
// }

///For leave Screeen
ColorSwatch<int> colorsStatus(String status) {
  if (status == '0') {
    return Colors.deepOrangeAccent;
  } else if (status == '1') {
    return Colors.green;
  } else {
    return Colors.redAccent;
  }
}

String getStatus(String status) {
  if (status == '0') {
    return 'Pending';
  } else if (status == '1') {
    return 'Approved';
  } else {
    return 'Rejected';
  }
}
