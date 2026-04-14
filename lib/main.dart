import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:hr_portal_new_ui_flutter/screen/attendance_screen.dart';
import 'package:hr_portal_new_ui_flutter/screen/home_screen.dart';
import 'package:hr_portal_new_ui_flutter/screen/leave_screen.dart';
import 'package:hr_portal_new_ui_flutter/screen/login_screen.dart';
import 'package:hr_portal_new_ui_flutter/screen/pay_slip_screen.dart';
import 'package:hr_portal_new_ui_flutter/screen/profile_screen.dart';
import 'package:hr_portal_new_ui_flutter/screen/splash_screen.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  SystemChrome.setPreferredOrientations([DeviceOrientation.portraitUp]);
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      theme: ThemeData(fontFamily: 'Poppins'),
      getPages: [
        GetPage(
          name: '/',
          page: () => SplashScreen(),
          transition: Transition.rightToLeftWithFade,
        ),
        GetPage(
          name: '/loginScreen',
          page: () => LoginScreen(),
          transition: Transition.rightToLeftWithFade,
        ),
        GetPage(
            name: '/homeScreen',
            page: () => HomeScreen(),
            transition: Transition.rightToLeftWithFade),
        GetPage(
            name: '/profileScreen',
            page: () => ProfileScreen(),
            transition: Transition.rightToLeftWithFade),
        GetPage(
            name: '/paySlipScreen',
            page: () => PaySlipScreen(),
            transition: Transition.rightToLeftWithFade),
        GetPage(
            name: '/leaveScreen',
            page: () => LeaveScreen(),
            transition: Transition.rightToLeftWithFade),
        GetPage(
            name: '/attendanceScreen',
            page: () => AttendanceScreen(),
            transition: Transition.rightToLeftWithFade),
      ],
    );
  }
}
