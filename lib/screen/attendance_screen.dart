import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:hr_portal_new_ui_flutter/controller/attendance_controller.dart';
import 'package:loading_animation_widget/loading_animation_widget.dart';
import 'package:month_picker_dialog/month_picker_dialog.dart';
import '../constants/colors.dart';
import '../constants/constant.dart';
import 'package:intl/intl.dart';

import '../packages/internet/internet_popup.dart';

class AttendanceScreen extends StatelessWidget {
  AttendanceScreen({super.key});
  final AttendanceController attendanceController = Get.find();

  @override
  Widget build(BuildContext context) {
    InternetPopup().initialize(context: context);
    return Scaffold(
      body: Stack(
        children: [
          Container(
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
                          'Attendance',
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
                    constraints: BoxConstraints(minHeight: Get.height * 0.85),
                    decoration: const BoxDecoration(
                        color: background,
                        borderRadius: BorderRadius.only(
                            topLeft: Radius.circular(25),
                            topRight: Radius.circular(25))),
                    child: Column(
                      children: [
                        Padding(
                          padding: EdgeInsets.symmetric(
                              vertical: 20.0, horizontal: Get.width * 0.05),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceAround,
                            children: [
                              const Text(
                                'Select Month',
                                style: TextStyle(fontWeight: FontWeight.bold),
                              ),
                              Container(
                                padding: const EdgeInsets.all(10.0),
                                width: Get.width * 0.45,
                                decoration: BoxDecoration(
                                    border: Border.all(color: Colors.grey)),
                                child: Obx(
                                  () => Text(attendanceController.month.value),
                                ),
                              ),
                              FittedBox(
                                fit: BoxFit.fitHeight,
                                child: IconButton(
                                  onPressed: () async {
                                    showMonthPicker(
                                      headerColor: Colors.deepPurple,
                                      selectedMonthBackgroundColor:
                                          Colors.deepPurple,
                                      unselectedMonthTextColor: Colors.black,
                                      selectedMonthTextColor: Colors.white,
                                      context: context,
                                      initialDate: DateTime.now(),
                                    ).then((date) {
                                      if (date != null) {
                                        attendanceController.apiMonth =
                                            DateFormat("M,yyyy").format(date);
                                        attendanceController.month.value =
                                            DateFormat("MMMM-yy").format(date);
                                        attendanceController.getAttendance();
                                      }
                                    });
                                  },
                                  icon: const Icon(Icons.calendar_month,
                                      size: 32.0),
                                  color: Colors.deepPurple,
                                ),
                              )
                            ],
                          ),
                        ),
                        Container(
                          color: blue,
                          width: double.infinity,
                          child: const Padding(
                            padding: EdgeInsets.symmetric(vertical: 15.0),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Padding(
                                  padding:
                                      EdgeInsets.symmetric(horizontal: 18.0),
                                  child: Text(
                                    'Date',
                                    style: TextStyle(
                                        color: Colors.white,
                                        fontWeight: FontWeight.bold),
                                  ),
                                ),
                                SizedBox(
                                  width: 5.0,
                                ),
                                Flexible(
                                  child: Text(
                                    'Project Name',
                                    style: TextStyle(
                                        color: Colors.white,
                                        fontWeight: FontWeight.bold),
                                  ),
                                ),
                                SizedBox(
                                  width: 5.0,
                                ),
                                Flexible(
                                  child: Text(
                                    'Assigned Location',
                                    style: TextStyle(
                                        color: Colors.white,
                                        fontWeight: FontWeight.bold),
                                  ),
                                ),
                                SizedBox(
                                  width: 5.0,
                                ),
                                Flexible(
                                  child: Text(
                                    'CheckIn Location',
                                    style: TextStyle(
                                        color: Colors.white,
                                        fontWeight: FontWeight.bold),
                                  ),
                                ),
                                SizedBox(
                                  width: 5.0,
                                ),
                                Text(
                                  'Status',
                                  style: TextStyle(
                                      color: Colors.white,
                                      fontWeight: FontWeight.bold),
                                ),
                              ],
                            ),
                          ),
                        ),
                        Obx(
                          () => attendanceController.attendanceList.isEmpty
                              ? Center(
                                  heightFactor: Get.height * 0.025,
                                  child: const Text(
                                    'No Data',
                                    style:
                                        TextStyle(fontWeight: FontWeight.bold),
                                  ),
                                )
                              : Center(
                                  child: ListView.builder(
                                      reverse: true,
                                      shrinkWrap: true,
                                      physics:
                                          const NeverScrollableScrollPhysics(),
                                      itemCount: attendanceController
                                          .attendanceList.length,
                                      itemBuilder: (context, index) {
                                        final post = attendanceController
                                            .attendanceList[index];
                                        return SizedBox(
                                          width: double.infinity,
                                          child: Padding(
                                            padding: const EdgeInsets.only(
                                                left: 15.0,
                                                right: 15.0,
                                                top: 10.0),
                                            child: Column(
                                              children: [
                                                Row(
                                                  mainAxisAlignment:
                                                      MainAxisAlignment
                                                          .spaceBetween,
                                                  children: [
                                                    Text(
                                                      post.date,
                                                      style: const TextStyle(
                                                          color: Colors.black,
                                                          fontWeight:
                                                              FontWeight.bold),
                                                    ),
                                                    const SizedBox(
                                                      width: 5.0,
                                                    ),
                                                    Flexible(
                                                      child: Text(
                                                        post.projectName,
                                                        style: const TextStyle(
                                                            color: Colors.black,
                                                            fontWeight:
                                                                FontWeight
                                                                    .normal),
                                                      ),
                                                    ),
                                                    const SizedBox(
                                                      width: 5.0,
                                                    ),
                                                    Flexible(
                                                      child: Text(
                                                        post.projectAddress,
                                                        style: const TextStyle(
                                                            color: Colors.black,
                                                            fontWeight:
                                                                FontWeight
                                                                    .normal),
                                                      ),
                                                    ),
                                                    const SizedBox(
                                                      width: 5.0,
                                                    ),
                                                    Flexible(
                                                      child: Text(
                                                        post.locationDetails
                                                            .address,
                                                        style: const TextStyle(
                                                            color: Colors.black,
                                                            fontWeight:
                                                                FontWeight
                                                                    .normal),
                                                      ),
                                                    ),
                                                    const SizedBox(
                                                      width: 5.0,
                                                    ),
                                                    Flexible(
                                                      child: Text(
                                                        getStatus(post.status),
                                                        style: TextStyle(
                                                            color: colorsStatus(
                                                                post.status),
                                                            fontWeight:
                                                                FontWeight
                                                                    .normal),
                                                      ),
                                                    ),
                                                  ],
                                                ),
                                                Divider(
                                                  thickness: 2.0,
                                                  color: Colors
                                                      .deepPurple.shade200,
                                                )
                                              ],
                                            ),
                                          ),
                                        );
                                      })),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
          Obx(() => attendanceController.loading.value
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
    );
  }
}
