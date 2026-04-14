import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:hr_portal_new_ui_flutter/constants/colors.dart';
import 'package:hr_portal_new_ui_flutter/controller/profile_screen_controller.dart';
import 'package:hr_portal_new_ui_flutter/screen/widget/logout_bottom.dart';
import 'package:loading_animation_widget/loading_animation_widget.dart';

import '../packages/internet/internet_popup.dart';

class ProfileScreen extends StatelessWidget {
  ProfileScreen({super.key});
  final ProfileScreenController profileScreenController = Get.find();

  @override
  Widget build(BuildContext context) {
    InternetPopup().initialize(context: context);
    return Scaffold(
      body: Obx(
        () => profileScreenController.loading.value
            ? Container(
                height: Get.height,
                width: Get.width,
                color: black.withOpacity(0.3),
                child: Center(
                  child: LoadingAnimationWidget.halfTriangleDot(
                      color: blue, size: Get.width * 0.14),
                ),
              )
            : Container(
                color: blue,
                height: Get.height,
                width: Get.width,
                child: SingleChildScrollView(
                  child: Column(
                    children: [
                      Container(
                        margin: EdgeInsets.only(top: Get.height * 0.05),
                        padding: EdgeInsets.symmetric(
                            vertical: Get.height * 0.03,
                            horizontal: Get.width * 0.08),
                        child: Row(
                          //mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            InkWell(
                              child: IconButton(
                                icon: const Icon(Icons.arrow_back),
                                color: white,
                                onPressed: () {
                                  Get.back();
                                },
                              ),
                            ),
                            SizedBox(
                              width: Get.width * 0.20,
                            ),
                            const Text(
                              'PROFILE',
                              style: TextStyle(
                                  color: white,
                                  fontWeight: FontWeight.bold,
                                  fontSize: 17.0),
                            )
                          ],
                        ),
                      ),
                      Container(
                        width: Get.width,
                        constraints:
                            BoxConstraints(minHeight: Get.height * 0.85),
                        decoration: const BoxDecoration(
                            color: background,
                            borderRadius: BorderRadius.only(
                                topLeft: Radius.circular(25),
                                topRight: Radius.circular(25))),
                        child: Padding(
                            padding: EdgeInsets.symmetric(
                                horizontal: Get.width * 0.05),
                            child: Column(
                              children: [
                                Container(
                                    padding: EdgeInsets.symmetric(
                                      vertical: Get.height * 0.03,
                                    ),
                                    child: Row(
                                      children: [
                                        const CircleAvatar(
                                          radius: 35,
                                          child: ClipOval(
                                              child: Icon(Icons.person)),
                                        ),
                                        Padding(
                                          padding:
                                              const EdgeInsets.only(left: 50.0),
                                          child: Column(
                                            crossAxisAlignment:
                                                CrossAxisAlignment.start,
                                            children: [
                                              Text(
                                                  profileScreenController
                                                      .profileModel!.name,
                                                  style: const TextStyle(
                                                      color: black,
                                                      fontWeight:
                                                          FontWeight.bold,
                                                      fontSize: 18)),
                                              Text(
                                                  profileScreenController
                                                      .profileModel!.role,
                                                  style: const TextStyle(
                                                      color: black))
                                            ],
                                          ),
                                        )
                                      ],
                                    )),
                                ListTile(
                                  leading: const Icon(Icons.phone),
                                  visualDensity:
                                      const VisualDensity(vertical: -4),
                                  title: const Text('Contact Number'),
                                  trailing: Text(
                                    profileScreenController.profileModel!.phone,
                                    style: const TextStyle(
                                        fontSize: 14.0, color: blue),
                                  ),
                                ),
                                ListTile(
                                  leading:
                                      const Icon(Icons.calendar_month_outlined),
                                  visualDensity:
                                      const VisualDensity(vertical: -4),
                                  title: const Text('Joining Date'),
                                  trailing: Text(
                                    profileScreenController
                                        .profileModel!.joiningDate,
                                    style: const TextStyle(
                                        fontSize: 14.0, color: blue),
                                  ),
                                ),
                                ListTile(
                                  leading: const Icon(Icons.location_on),
                                  visualDensity:
                                      const VisualDensity(vertical: -4),
                                  title: const Text('Address'),
                                  trailing: Text(
                                    profileScreenController
                                        .profileModel!.address,
                                    style: const TextStyle(
                                        fontSize: 14.0, color: blue),
                                  ),
                                ),
                                ListTile(
                                  leading: const Icon(
                                      Icons.account_balance_outlined),
                                  visualDensity:
                                      const VisualDensity(vertical: -4),
                                  title: const Text('Bank Name'),
                                  trailing: Text(
                                    profileScreenController
                                        .profileModel!.bankname,
                                    style: const TextStyle(
                                        fontSize: 14.0, color: blue),
                                  ),
                                ),
                                ListTile(
                                  leading: const Icon(Icons.credit_card),
                                  visualDensity:
                                      const VisualDensity(vertical: -4),
                                  title: const Text('Account Number'),
                                  trailing: Text(
                                    profileScreenController
                                        .profileModel!.accountnumber,
                                    style: const TextStyle(
                                        fontSize: 14.0, color: blue),
                                  ),
                                ),
                                ListTile(
                                  leading: const Icon(Icons.credit_score_sharp),
                                  visualDensity:
                                      const VisualDensity(vertical: -4),
                                  title: const Text('IFSC Code'),
                                  trailing: Text(
                                    profileScreenController.profileModel!.ifsc,
                                    style: const TextStyle(
                                        fontSize: 14.0, color: blue),
                                  ),
                                ),
                                SizedBox(
                                  height: Get.height * 0.005,
                                ),
                                Divider(
                                  color: grey.withOpacity(0.8),
                                ),
                                SizedBox(
                                  height: Get.height * 0.005,
                                ),
                                const ListTile(
                                  leading: Icon(Icons.notifications),
                                  visualDensity: VisualDensity(vertical: -4),
                                  title: Text('Notifications'),
                                  trailing: Text(
                                    'ON',
                                    style:
                                        TextStyle(fontSize: 14.0, color: blue),
                                  ),
                                ),
                                const ListTile(
                                  leading: Icon(Icons.translate),
                                  visualDensity: VisualDensity(vertical: -4),
                                  title: Text('Language'),
                                  trailing: Text(
                                    'English',
                                    style:
                                        TextStyle(fontSize: 14.0, color: blue),
                                  ),
                                ),
                                const ListTile(
                                    leading: Icon(Icons.settings),
                                    visualDensity: VisualDensity(vertical: -4),
                                    title: Text('Settings'),
                                    trailing:
                                        Icon(Icons.keyboard_arrow_right_sharp)),
                                SizedBox(
                                  height: Get.height * 0.005,
                                ),
                                Divider(
                                  color: grey.withOpacity(0.5),
                                ),
                                SizedBox(
                                  height: Get.height * 0.005,
                                ),
                                ListTile(
                                  onTap: () {
                                    Get.bottomSheet(const LogoutBottomSheet());
                                  },
                                  leading: const Icon(Icons.logout),
                                  visualDensity:
                                      const VisualDensity(vertical: -4),
                                  title: const Text('Logout'),
                                  trailing: const Icon(
                                      Icons.keyboard_arrow_right_sharp),
                                ),
                              ],
                            )),
                      ),
                    ],
                  ),
                ),
              ),
      ),
    );
  }
}
