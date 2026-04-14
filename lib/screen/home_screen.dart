import 'package:auto_size_text/auto_size_text.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:hr_portal_new_ui_flutter/controller/home_screen_controller.dart';
import 'package:loading_animation_widget/loading_animation_widget.dart';
import 'package:toast/toast.dart';
import '../constants/colors.dart';
import '../constants/constant.dart';
import '../controller/attendance_controller.dart';
import '../controller/leave_screen_controller.dart';
import '../controller/profile_screen_controller.dart';
import '../packages/internet/internet_popup.dart';

class HomeScreen extends StatelessWidget {
  HomeScreen({super.key});
  final HomeScreenController homeScreenController =
      Get.put(HomeScreenController());
  final ProfileScreenController profileScreenController =
      Get.put(ProfileScreenController());
  final LeaveScreenController leaveScreenController =
      Get.put(LeaveScreenController());
  final AttendanceController attendanceController =
      Get.put(AttendanceController());

  @override
  Widget build(BuildContext context) {
    InternetPopup().initialize(context: context);
    ToastContext().init(context);
    homeScreenController.checkGpsForEnter();
    return Scaffold(
        body: Obx(
      () => homeScreenController.loading.value
          ? Container(
              height: Get.height,
              width: Get.width,
              color: black.withOpacity(0.3),
              child: Center(
                child: LoadingAnimationWidget.halfTriangleDot(
                    color: blue, size: Get.width * 0.14),
              ),
            )
          : Stack(
              children: [
                Container(
                  color: blue,
                  child: SingleChildScrollView(
                    child: Column(
                      children: [
                        Obx(
                          () => Container(
                            margin: EdgeInsets.only(top: Get.height * 0.09),
                            padding: EdgeInsets.symmetric(
                                vertical: Get.height * 0.03,
                                horizontal: Get.width * 0.08),
                            child: Row(
                              children: [
                                CircleAvatar(
                                  radius: 30,
                                  child: ClipOval(
                                      child:
                                          homeScreenController.profile!.photo !=
                                                  null
                                              ? Image(
                                                  fit: BoxFit.cover,
                                                  width: 90.0,
                                                  height: 90.0,
                                                  image: NetworkImage(
                                                      homeScreenController
                                                          .profile!.photo
                                                          .toString()))
                                              : const Icon(Icons.person)),
                                ),
                                Padding(
                                  padding:
                                      EdgeInsets.only(left: Get.width * 0.02),
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      AutoSizeText(
                                        homeScreenController.profile!.name,
                                        style: const TextStyle(
                                          fontSize: 15,
                                          fontWeight: FontWeight.w600,
                                          color: white,
                                        ),
                                        maxLines: 2,
                                        minFontSize: 5,
                                      ),
                                      // Text(homeScreenController.profile!.name,
                                      //     style: const TextStyle(
                                      //         color: white,
                                      //         fontWeight: FontWeight.w600,
                                      //         fontSize: 10)),
                                      Text(homeScreenController.role.value,
                                          style: const TextStyle(color: white))
                                    ],
                                  ),
                                ),
                                const Spacer(),
                                Visibility(
                                  visible: homeScreenController.checkOut.value,
                                  child: ElevatedButton(
                                      style: const ButtonStyle(
                                          // minimumSize: MaterialStatePropertyAll(
                                          //     Size.fromRadius(10.0)),
                                          // maximumSize: MaterialStatePropertyAll(
                                          //     Size.fromWidth(130.0)),
                                          shape: MaterialStatePropertyAll(
                                              RoundedRectangleBorder(
                                                  borderRadius:
                                                      BorderRadius.all(
                                                          Radius.circular(
                                                              5.0)))),
                                          backgroundColor:
                                              MaterialStatePropertyAll(white)),
                                      onPressed: () {
                                        homeScreenController.checkoutDialog();
                                      },
                                      child: const Text('Check-Out',
                                          style: TextStyle(color: darkBlue))),
                                ),
                              ],
                            ),
                          ),
                        ),
                        Container(
                          width: Get.width,
                          decoration: const BoxDecoration(
                              color: background,
                              borderRadius: BorderRadius.only(
                                  topLeft: Radius.circular(25),
                                  topRight: Radius.circular(25))),
                          child: Padding(
                            padding: EdgeInsets.symmetric(
                                horizontal: Get.width * 0.05),
                            child: Visibility(
                              visible: homeScreenController.checkInCheck.value,
                              replacement: checkInPage(),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Row(
                                    mainAxisAlignment:
                                        MainAxisAlignment.spaceAround,
                                    children: [
                                      Flexible(
                                        child: Padding(
                                          padding: const EdgeInsets.symmetric(
                                              vertical: 30.0),
                                          child: Column(
                                            mainAxisAlignment:
                                                MainAxisAlignment.spaceBetween,
                                            crossAxisAlignment:
                                                CrossAxisAlignment.start,
                                            children: [
                                              const Text(
                                                'Assigned Location',
                                                style: TextStyle(
                                                    fontWeight:
                                                        FontWeight.w600),
                                              ),
                                              SizedBox(
                                                height: Get.height * 0.015,
                                              ),
                                              Text(
                                                homeScreenController
                                                    .profile!.projectAddress,
                                                //style: TextStyle(fontWeight: FontWeight.w600),
                                              ),
                                              SizedBox(
                                                height: Get.height * 0.015,
                                              ),
                                              SizedBox(
                                                width: double.infinity,
                                                child: OutlinedButton(
                                                  onPressed: () {},
                                                  style: OutlinedButton.styleFrom(
                                                      side: const BorderSide(
                                                          color: darkBlue,
                                                          width: 1.5),
                                                      backgroundColor:
                                                          background,
                                                      shape: const RoundedRectangleBorder(
                                                          borderRadius:
                                                              BorderRadius.all(
                                                                  Radius.circular(
                                                                      5.0)))),
                                                  child: const Text(
                                                    'OPEN IN MAP',
                                                    style: TextStyle(
                                                        color: darkBlue),
                                                  ),
                                                ),
                                              )
                                            ],
                                          ),
                                        ),
                                      ),
                                      SizedBox(
                                        width: Get.width * 0.1,
                                      ),
                                      Flexible(
                                        child: Padding(
                                          padding: const EdgeInsets.symmetric(
                                              vertical: 30.0),
                                          child: Column(
                                            crossAxisAlignment:
                                                CrossAxisAlignment.start,
                                            children: [
                                              const Text(
                                                'Date',
                                                style: TextStyle(
                                                    fontWeight:
                                                        FontWeight.w600),
                                              ),
                                              SizedBox(
                                                height: Get.height * 0.015,
                                              ),
                                              Text(
                                                '${homeScreenController.date}, 09:30 AM',
                                              ),
                                              SizedBox(
                                                height: Get.height * 0.015,
                                              ),
                                              SizedBox(
                                                width: double.infinity,
                                                child: ElevatedButton(
                                                    style: const ButtonStyle(
                                                        shape: MaterialStatePropertyAll(
                                                            RoundedRectangleBorder(
                                                                borderRadius: BorderRadius.all(
                                                                    Radius.circular(
                                                                        5.0)))),
                                                        backgroundColor:
                                                            MaterialStatePropertyAll(
                                                                darkBlue)),
                                                    onPressed: () =>
                                                        homeScreenController
                                                            .openCamera(true),
                                                    child: const Text('CHECK-IN',
                                                        style: TextStyle(
                                                            color: white))),
                                              )
                                            ],
                                          ),
                                        ),
                                      )
                                    ],
                                  ),
                                  Text(
                                    'OVERVIEW',
                                    style: TextStyle(
                                        fontWeight: FontWeight.w600,
                                        color: black.withOpacity(0.8)),
                                  ),
                                  SizedBox(
                                    height: Get.height * 0.01,
                                  ),
                                  const Card(
                                    shadowColor: grey,
                                    elevation: 5,
                                    shape: RoundedRectangleBorder(
                                        borderRadius: BorderRadius.all(
                                            Radius.circular(8))),
                                    color: white,
                                    surfaceTintColor: white,
                                    child: Padding(
                                      padding:
                                          EdgeInsets.symmetric(vertical: 35.0),
                                      child: Row(
                                        mainAxisAlignment:
                                            MainAxisAlignment.spaceAround,
                                        children: [
                                          Column(
                                            children: [
                                              Text('WORK',
                                                  style: TextStyle(
                                                      color: Color.fromARGB(
                                                          255, 0, 63, 6),
                                                      fontWeight:
                                                          FontWeight.w600)),
                                              Text('20',
                                                  style: TextStyle(
                                                      color: Color.fromARGB(
                                                          255, 0, 63, 6),
                                                      fontWeight:
                                                          FontWeight.w600)),
                                            ],
                                          ),
                                          Column(
                                            children: [
                                              Text('PRESENT',
                                                  style: TextStyle(
                                                      color: Color.fromARGB(
                                                          255, 245, 185, 90),
                                                      fontWeight:
                                                          FontWeight.w600)),
                                              Text('05',
                                                  style: TextStyle(
                                                      color: Color.fromARGB(
                                                          255, 245, 185, 90),
                                                      fontWeight:
                                                          FontWeight.w600)),
                                            ],
                                          ),
                                          Column(
                                            children: [
                                              Text('ABSENCE',
                                                  style: TextStyle(
                                                      color: Colors.red,
                                                      fontWeight:
                                                          FontWeight.w600)),
                                              Text('01',
                                                  style: TextStyle(
                                                      color: Colors.red,
                                                      fontWeight:
                                                          FontWeight.w600)),
                                            ],
                                          ),
                                        ],
                                      ),
                                    ),
                                  ),
                                  SizedBox(
                                    height: Get.height * 0.02,
                                  ),
                                  Text(
                                    'DASHBOARD',
                                    style: TextStyle(
                                        fontWeight: FontWeight.w600,
                                        color: black.withOpacity(0.8)),
                                  ),
                                  SizedBox(
                                    height: Get.height * 0.01,
                                  ),
                                  Card(
                                    color: white,
                                    surfaceTintColor: white,
                                    shadowColor: grey,
                                    shape: const RoundedRectangleBorder(
                                        borderRadius: BorderRadius.all(
                                            Radius.circular(8))),
                                    elevation: 5,
                                    child: GridView.count(
                                        childAspectRatio: 1.5,
                                        padding: const EdgeInsets.symmetric(
                                            horizontal: 25.0, vertical: 20.0),
                                        //crossAxisSpacing: 50.0,
                                        shrinkWrap: true,
                                        primary: false,
                                        crossAxisCount: 2,
                                        children: [
                                          Container(
                                            decoration: BoxDecoration(
                                                border: Border(
                                                    right: BorderSide(
                                                        color: grey
                                                            .withOpacity(0.2)
                                                            .withOpacity(0.2)),
                                                    bottom: BorderSide(
                                                        color: grey.withOpacity(
                                                            0.2)))),
                                            child: Column(
                                              mainAxisAlignment:
                                                  MainAxisAlignment.center,
                                              children: [
                                                InkWell(
                                                  onTap: () => Get.toNamed(
                                                      '/attendanceScreen'),
                                                  child: const CircleAvatar(
                                                      backgroundColor:
                                                          Color.fromARGB(255,
                                                              236, 253, 224),
                                                      radius: 25.0,
                                                      child: ClipOval(
                                                        child: Icon(
                                                            Icons.fingerprint),
                                                      )),
                                                ),
                                                const SizedBox(
                                                  height: 6,
                                                ),
                                                const Text(
                                                  "ATTENDANCE",
                                                  style: TextStyle(
                                                      fontWeight:
                                                          FontWeight.w500,
                                                      fontSize: 11.0),
                                                ),
                                              ],
                                            ),
                                          ),
                                          Container(
                                            decoration: BoxDecoration(
                                                border: Border(
                                                    bottom: BorderSide(
                                                        color: grey.withOpacity(
                                                            0.2)))),
                                            child: InkWell(
                                              onTap: () =>
                                                  Get.toNamed('/profileScreen'),
                                              child: const Column(
                                                mainAxisAlignment:
                                                    MainAxisAlignment.center,
                                                children: [
                                                  CircleAvatar(
                                                      backgroundColor:
                                                          Color.fromARGB(255,
                                                              253, 225, 225),
                                                      radius: 25.0,
                                                      child: ClipOval(
                                                        child:
                                                            Icon(Icons.person),
                                                      )),
                                                  SizedBox(
                                                    height: 6,
                                                  ),
                                                  Text(
                                                    "PROFILE",
                                                    style: TextStyle(
                                                        fontWeight:
                                                            FontWeight.w500,
                                                        fontSize: 11.0),
                                                  ),
                                                ],
                                              ),
                                            ),
                                          ),
                                          Container(
                                            decoration: BoxDecoration(
                                                border: Border(
                                                    right: BorderSide(
                                                        color: grey.withOpacity(
                                                            0.2)))),
                                            child: Column(
                                              mainAxisAlignment:
                                                  MainAxisAlignment.center,
                                              children: [
                                                InkWell(
                                                  onTap: () => Get.toNamed(
                                                      '/leaveScreen'),
                                                  child: const CircleAvatar(
                                                      backgroundColor:
                                                          Color.fromARGB(255,
                                                              230, 249, 253),
                                                      radius: 25.0,
                                                      child: ClipOval(
                                                        child: Icon(Icons
                                                            .calendar_month_outlined),
                                                      )),
                                                ),
                                                const SizedBox(
                                                  height: 6,
                                                ),
                                                const Text(
                                                  "LEAVES",
                                                  style: TextStyle(
                                                      fontWeight:
                                                          FontWeight.w500,
                                                      fontSize: 11.0),
                                                ),
                                              ],
                                            ),
                                          ),
                                          Column(
                                            mainAxisAlignment:
                                                MainAxisAlignment.center,
                                            children: [
                                              InkWell(
                                                onTap: () => Get.toNamed(
                                                    '/paySlipScreen'),
                                                child: const CircleAvatar(
                                                    backgroundColor:
                                                        Color.fromARGB(
                                                            255, 245, 229, 253),
                                                    radius: 25.0,
                                                    child: ClipOval(
                                                      child: Icon(Icons
                                                          .document_scanner_outlined),
                                                    )),
                                              ),
                                              const SizedBox(
                                                height: 6,
                                              ),
                                              const Text(
                                                "PAYSLIP",
                                                style: TextStyle(
                                                    fontWeight: FontWeight.w500,
                                                    fontSize: 11.0),
                                              ),
                                            ],
                                          ),
                                        ]),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                Obx(() => homeScreenController.clickLoading.value
                    ? Container(
                        height: Get.height,
                        width: Get.width,
                        color: black.withOpacity(0.3),
                        child: Center(
                          child: LoadingAnimationWidget.halfTriangleDot(
                              color: blue, size: Get.width * 0.14),
                        ),
                      )
                    : const SizedBox())
              ],
            ),
    ));
  }

  Widget checkInPage() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SizedBox(
          height: Get.height * 0.01,
        ),
        Obx(
          () => Visibility(
            visible: homeScreenController.add.value,
            child: ListTile(
              leading: const Text(
                'Project',
                style: TextStyle(fontWeight: FontWeight.w700, fontSize: 16),
              ),
              trailing: InkWell(
                onTap: () {
                  homeScreenController.addLayout();
                  homeScreenController.add(false);
                },
                child: const Text(
                  '+ADD',
                  style: TextStyle(
                      fontWeight: FontWeight.w600, color: blue, fontSize: 15),
                ),
              ),
            ),
          ),
        ),
        Obx(
          () => Column(
            children: homeScreenController.addedLayouts.reversed
                .map((widget) => widget)
                .toList(),
          ),
        ),
        Card(
          elevation: 0.2,
          shape: const RoundedRectangleBorder(
              borderRadius: BorderRadius.all(Radius.zero)),
          color: white,
          surfaceTintColor: white,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(
                height: Get.height * 0.03,
              ),
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Image.asset(
                    AppImage.logo,
                    width: Get.width * 0.2,
                    height: Get.width * 0.2,
                  ),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        'Project Name',
                        style: TextStyle(fontWeight: FontWeight.w600),
                      ),
                      SizedBox(
                        height: Get.height * 0.01,
                      ),
                      Text(
                        'Vishal-De Mall Madurai.',
                        style: TextStyle(color: black.withOpacity(0.6)),
                      ),
                    ],
                  )
                ],
              ),
              SizedBox(
                height: Get.height * 0.018,
              ),
              const Text(
                'Assigned Location',
                style: TextStyle(fontWeight: FontWeight.w600),
              ),
              SizedBox(
                height: Get.height * 0.01,
              ),
              Text(
                'Vishal-De Mall Madurai.',
                style: TextStyle(color: black.withOpacity(0.6)),
              ),
              SizedBox(
                height: Get.height * 0.018,
              ),
              const Text(
                'Your Location',
                style: TextStyle(fontWeight: FontWeight.w600),
              ),
              SizedBox(
                height: Get.height * 0.01,
              ),
              Text(
                ' Madurai.',
                style: TextStyle(color: black.withOpacity(0.6)),
              ),
              SizedBox(
                height: Get.height * 0.018,
              ),
            ],
          ),
        ),
        SizedBox(
          height: Get.height * 0.017,
        ),
        Row(
          children: [
            Visibility(
              visible: !homeScreenController.completeLunch.value,
              child: Visibility(
                visible: homeScreenController.lunchButton.value,
                replacement: ElevatedButton(
                    style: const ButtonStyle(
                        shape: MaterialStatePropertyAll(RoundedRectangleBorder(
                            borderRadius:
                                BorderRadius.all(Radius.circular(5.0)))),
                        backgroundColor:
                            MaterialStatePropertyAll(Colors.redAccent)),
                    onPressed: () {
                      homeScreenController.takeBreak('lunch', false);
                    },
                    child: const Text('STOP LUNCH',
                        style: TextStyle(color: white))),
                child: ElevatedButton(
                    style: const ButtonStyle(
                        shape: MaterialStatePropertyAll(RoundedRectangleBorder(
                            borderRadius:
                                BorderRadius.all(Radius.circular(5.0)))),
                        backgroundColor: MaterialStatePropertyAll(darkBlue)),
                    onPressed: () {
                      homeScreenController.breakButton.value
                          ? homeScreenController.takeBreak('lunch', true)
                          : Toast.show(
                              'Complete Break',
                              gravity: Toast.bottom,
                              textStyle:
                                  const TextStyle(color: black, fontSize: 15.0),
                              backgroundColor: white,
                              duration: 3,
                            );
                    },
                    child: const Text('START LUNCH',
                        style: TextStyle(color: white))),
              ),
            ),
            const Spacer(),
            Obx(
              () => Visibility(
                visible: !homeScreenController.completeBreak.value,
                child: Visibility(
                  visible: homeScreenController.breakButton.value,
                  replacement: ElevatedButton(
                      style: const ButtonStyle(
                          shape: MaterialStatePropertyAll(
                              RoundedRectangleBorder(
                                  borderRadius:
                                      BorderRadius.all(Radius.circular(5.0)))),
                          backgroundColor:
                              MaterialStatePropertyAll(Colors.redAccent)),
                      onPressed: () {
                        homeScreenController.takeBreak('break', false);
                      },
                      child: const Text('STOP BREAK',
                          style: TextStyle(color: white))),
                  child: ElevatedButton(
                      style: const ButtonStyle(
                          shape: MaterialStatePropertyAll(
                              RoundedRectangleBorder(
                                  borderRadius:
                                      BorderRadius.all(Radius.circular(5.0)))),
                          backgroundColor: MaterialStatePropertyAll(darkBlue)),
                      onPressed: () {
                        homeScreenController.lunchButton.value
                            ? homeScreenController.takeBreak('break', true)
                            : Toast.show(
                                'Complete Lunch',
                                gravity: Toast.bottom,
                                textStyle: const TextStyle(
                                    color: black, fontSize: 15.0),
                                backgroundColor: white,
                                duration: 3,
                              );
                      },
                      child: const Text('START BREAK',
                          style: TextStyle(color: white))),
                ),
              ),
            ),
          ],
        ),
        SizedBox(
          height: Get.height * 0.02,
        ),
        Text(
          'DASHBOARD',
          style: TextStyle(
              fontWeight: FontWeight.w600, color: black.withOpacity(0.8)),
        ),
        SizedBox(
          height: Get.height * 0.01,
        ),
        Card(
          color: white,
          surfaceTintColor: white,
          shadowColor: grey,
          shape: const RoundedRectangleBorder(
              borderRadius: BorderRadius.all(Radius.circular(8))),
          elevation: 5,
          child: GridView.count(
              childAspectRatio: 1.5,
              padding:
                  const EdgeInsets.symmetric(horizontal: 25.0, vertical: 20.0),
              //crossAxisSpacing: 50.0,
              shrinkWrap: true,
              primary: false,
              crossAxisCount: 2,
              children: [
                Container(
                  decoration: BoxDecoration(
                      border: Border(
                          right: BorderSide(
                              color: grey.withOpacity(0.2).withOpacity(0.2)),
                          bottom: BorderSide(color: grey.withOpacity(0.2)))),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      InkWell(
                        onTap: () => Get.toNamed('/attendanceScreen'),
                        child: const CircleAvatar(
                            backgroundColor: Color.fromARGB(255, 236, 253, 224),
                            radius: 25.0,
                            child: ClipOval(
                              child: Icon(Icons.fingerprint),
                            )),
                      ),
                      const SizedBox(
                        height: 6,
                      ),
                      const Text(
                        "ATTENDANCE",
                        style: TextStyle(
                            fontWeight: FontWeight.w500, fontSize: 11.0),
                      ),
                    ],
                  ),
                ),
                Container(
                  decoration: BoxDecoration(
                      border: Border(
                          bottom: BorderSide(color: grey.withOpacity(0.2)))),
                  child: InkWell(
                    onTap: () => Get.toNamed('/profileScreen'),
                    child: const Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        CircleAvatar(
                            backgroundColor: Color.fromARGB(255, 253, 225, 225),
                            radius: 25.0,
                            child: ClipOval(
                              child: Icon(Icons.person),
                            )),
                        SizedBox(
                          height: 6,
                        ),
                        Text(
                          "PROFILE",
                          style: TextStyle(
                              fontWeight: FontWeight.w500, fontSize: 11.0),
                        ),
                      ],
                    ),
                  ),
                ),
                Container(
                  decoration: BoxDecoration(
                      border: Border(
                          right: BorderSide(color: grey.withOpacity(0.2)))),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      InkWell(
                        onTap: () => Get.toNamed('/leaveScreen'),
                        child: const CircleAvatar(
                            backgroundColor: Color.fromARGB(255, 230, 249, 253),
                            radius: 25.0,
                            child: ClipOval(
                              child: Icon(Icons.calendar_month_outlined),
                            )),
                      ),
                      const SizedBox(
                        height: 6,
                      ),
                      const Text(
                        "LEAVES",
                        style: TextStyle(
                            fontWeight: FontWeight.w500, fontSize: 11.0),
                      ),
                    ],
                  ),
                ),
                Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    InkWell(
                      onTap: () => Get.toNamed('/paySlipScreen'),
                      child: const CircleAvatar(
                          backgroundColor: Color.fromARGB(255, 245, 229, 253),
                          radius: 25.0,
                          child: ClipOval(
                            child: Icon(Icons.document_scanner_outlined),
                          )),
                    ),
                    const SizedBox(
                      height: 6,
                    ),
                    const Text(
                      "PAYSLIP",
                      style: TextStyle(
                          fontWeight: FontWeight.w500, fontSize: 11.0),
                    ),
                  ],
                ),
              ]),
        ),
        SizedBox(
          height: Get.height * 0.02,
        ),
        Text(
          'History',
          style: TextStyle(
              fontWeight: FontWeight.w600, color: black.withOpacity(0.8)),
        ),
        SizedBox(
          height: Get.height * 0.015,
        ),
        ListTile(
          visualDensity: const VisualDensity(vertical: -4.0),
          leading: Text(
            'Check-in-Time',
            style: TextStyle(
                fontSize: 15.0,
                color: black.withOpacity(0.5),
                fontWeight: FontWeight.w600),
          ),
          trailing: Text(
            '${homeScreenController.attendance.value.checkinTime} - ${homeScreenController.attendance.value.checkoutTime}',
            style: TextStyle(
                fontSize: 15.0,
                color: black.withOpacity(0.5),
                fontWeight: FontWeight.w600),
          ),
        ),
        Obx(
          () => Visibility(
            visible: homeScreenController.breakTime.value,
            child: ListTile(
              visualDensity: const VisualDensity(vertical: -4.0),
              leading: Text(
                '1st Break',
                style: TextStyle(
                    fontSize: 15.0,
                    color: black.withOpacity(0.5),
                    fontWeight: FontWeight.w600),
              ),
              trailing: Text(
                homeScreenController.attendance.value.breakTime != null
                    ? homeScreenController.attendance.value.breakTime!
                    : '',
                style: TextStyle(
                    fontSize: 15.0,
                    color: black.withOpacity(0.5),
                    fontWeight: FontWeight.w600),
              ),
            ),
          ),
        ),
        Obx(
          () => Visibility(
            visible: homeScreenController.breakTime3.value,
            child: ListTile(
              visualDensity: const VisualDensity(vertical: -4.0),
              leading: Text(
                '2nd Break',
                style: TextStyle(
                    fontSize: 15.0,
                    color: black.withOpacity(0.5),
                    fontWeight: FontWeight.w600),
              ),
              trailing: Text(
                homeScreenController.attendance.value.breakTime3 != null
                    ? homeScreenController.attendance.value.breakTime3!
                    : '',
                style: TextStyle(
                    fontSize: 15.0,
                    color: black.withOpacity(0.5),
                    fontWeight: FontWeight.w600),
              ),
            ),
          ),
        ),
        Obx(
          () => Visibility(
            visible: homeScreenController.breakTime4.value,
            child: ListTile(
              visualDensity: const VisualDensity(vertical: -4.0),
              leading: Text(
                '3rd Break',
                style: TextStyle(
                    fontSize: 15.0,
                    color: black.withOpacity(0.5),
                    fontWeight: FontWeight.w600),
              ),
              trailing: Text(
                homeScreenController.attendance.value.breakTime4 != null
                    ? homeScreenController.attendance.value.breakTime4!
                    : '',
                style: TextStyle(
                    fontSize: 15.0,
                    color: black.withOpacity(0.5),
                    fontWeight: FontWeight.w600),
              ),
            ),
          ),
        ),
        Obx(
          () => Visibility(
            visible: homeScreenController.breakTime5.value,
            child: ListTile(
              visualDensity: const VisualDensity(vertical: -4.0),
              leading: Text(
                '4th Break',
                style: TextStyle(
                    fontSize: 15.0,
                    color: black.withOpacity(0.5),
                    fontWeight: FontWeight.w600),
              ),
              trailing: Text(
                homeScreenController.attendance.value.breakTime5 != null
                    ? homeScreenController.attendance.value.breakTime5!
                    : '',
                style: TextStyle(
                    fontSize: 15.0,
                    color: black.withOpacity(0.5),
                    fontWeight: FontWeight.w600),
              ),
            ),
          ),
        ),
        Obx(
          () => Visibility(
            visible: homeScreenController.breakTime6.value,
            child: ListTile(
              visualDensity: const VisualDensity(vertical: -4.0),
              leading: Text(
                '5th Break',
                style: TextStyle(
                    fontSize: 15.0,
                    color: black.withOpacity(0.5),
                    fontWeight: FontWeight.w600),
              ),
              trailing: Text(
                homeScreenController.attendance.value.breakTime6 != null
                    ? homeScreenController.attendance.value.breakTime6!
                    : '',
                style: TextStyle(
                    fontSize: 15.0,
                    color: black.withOpacity(0.5),
                    fontWeight: FontWeight.w600),
              ),
            ),
          ),
        ),
        Obx(
          () => Visibility(
            visible: homeScreenController.lunchTime.value,
            child: ListTile(
              visualDensity: const VisualDensity(vertical: -4.0),
              leading: Text(
                'Lunch',
                style: TextStyle(
                    fontSize: 15.0,
                    color: black.withOpacity(0.5),
                    fontWeight: FontWeight.w600),
              ),
              trailing: Text(
                homeScreenController.attendance.value.lunchTime != null
                    ? homeScreenController.attendance.value.lunchTime!
                    : '',
                style: TextStyle(
                    fontSize: 15.0,
                    color: black.withOpacity(0.5),
                    fontWeight: FontWeight.w600),
              ),
            ),
          ),
        ),
      ],
    );
  }
}
