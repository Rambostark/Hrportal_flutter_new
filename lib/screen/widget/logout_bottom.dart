import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:hr_portal_new_ui_flutter/constants/colors.dart';
import 'package:shared_preferences/shared_preferences.dart';

class LogoutBottomSheet extends StatelessWidget {
  const LogoutBottomSheet({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      color: white,
      height: 100.0,
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const Text('Are you sure, want to logout?'),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              ElevatedButton(
                onPressed: () {
                  Get.back();
                },
                style: const ButtonStyle(
                    shape: MaterialStatePropertyAll(RoundedRectangleBorder(
                        borderRadius: BorderRadius.all(Radius.circular(5.0)))),
                    backgroundColor: MaterialStatePropertyAll(Colors.blue)),
                child: const Text(
                  'Stay',
                  style: TextStyle(color: white),
                ),
              ),
              ElevatedButton(
                onPressed: () async {
                  SharedPreferences share =
                      await SharedPreferences.getInstance();
                  share.setBool('login', false);
                  Get.offAllNamed(
                      '/loginScreen'); // Navigate to the login screen and remove all previous routes
                },
                style: const ButtonStyle(
                    shape: MaterialStatePropertyAll(RoundedRectangleBorder(
                        borderRadius: BorderRadius.all(Radius.circular(5.0)))),
                    backgroundColor: MaterialStatePropertyAll(Colors.red)),
                child: const Text(
                  'Logout',
                  style: TextStyle(color: white),
                ),
              ),
            ],
          )
        ],
      ),
    );
  }
}
