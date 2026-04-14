import 'dart:io';
import 'package:device_info_plus/device_info_plus.dart';
import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';
import 'package:hr_portal_new_ui_flutter/model/login_model.dart';
import 'package:hr_portal_new_ui_flutter/sevice/api_service.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:toast/toast.dart';

class LoginController extends GetxController {
  RxBool passwordVisibility = true.obs;
  RxBool forgotPassword = true.obs;
  TextEditingController phone = TextEditingController();
  TextEditingController password = TextEditingController();
  TextEditingController email = TextEditingController();
  GlobalKey<FormState> form = GlobalKey<FormState>();

  Future<void> login() async {
    String? deviceId = await getId();
    var response = await ApiService.logIn(LoginRequest(
        phone: phone.text, password: password.text, deviceId: deviceId!));
    if (response?.status == 'success') {
      SharedPreferences sharedPreferences =
          await SharedPreferences.getInstance();
      sharedPreferences.setString('token', response!.token);
      sharedPreferences.setString('phone', phone.text);
      sharedPreferences.setString('role', response.role);
      sharedPreferences.setBool('login', true);
      Get.offNamed('/homeScreen');
    } else {
      //Toast.show(response.)
    }
  }

  Future<String?> getId() async {
    var deviceInfo = DeviceInfoPlugin();
    if (Platform.isIOS) {
      var iosDeviceInfo = await deviceInfo.iosInfo;
      return iosDeviceInfo.identifierForVendor; // unique ID on iOS
    } else if (Platform.isAndroid) {
      var androidDeviceInfo = await deviceInfo.androidInfo;
      return androidDeviceInfo.id; // unique ID on Android
    }
    return null;
  }
}
