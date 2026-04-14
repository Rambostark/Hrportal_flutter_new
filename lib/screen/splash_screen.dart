import 'dart:async';
import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../constants/constant.dart';
import '../packages/internet/internet_popup.dart';

class SplashScreen extends StatelessWidget {
  SplashScreen({super.key});
  late Timer timer;

  @override
  Widget build(BuildContext context) {
    InternetPopup().initialize(context: context);
    timer = Timer.periodic(const Duration(seconds: 3), (timer) {
      Future.delayed(
        const Duration(seconds: 7),
        () async {
          if (await InternetPopup().checkInternet()) {
            SharedPreferences sharedPreferences =
                await SharedPreferences.getInstance();
            if (sharedPreferences.getBool('login') != null &&
                sharedPreferences.getBool('login')!) {
              timer.cancel();
              Get.offNamed('/homeScreen');
            } else {
              timer.cancel();
              Get.offNamed('/loginScreen');
            }
          }
        },
      );
    });
    return SizedBox(
      height: Get.height,
      width: Get.width,
      child: Image.asset(
        AppImage.splash,
        fit: BoxFit.cover,
      ),
    );
  }
}
