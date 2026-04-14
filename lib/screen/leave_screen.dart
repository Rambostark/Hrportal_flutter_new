import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:hr_portal_new_ui_flutter/controller/leave_screen_controller.dart';
import 'package:intl/intl.dart';
import 'package:loading_animation_widget/loading_animation_widget.dart';
import 'package:toast/toast.dart';
import '../constants/colors.dart';
import '../constants/constant.dart';
import '../packages/internet/internet_popup.dart';

class LeaveScreen extends StatelessWidget {
  LeaveScreen({super.key});
  final LeaveScreenController leaveScreenController = Get.find();

  @override
  Widget build(BuildContext context) {
    InternetPopup().initialize(context: context);
    ToastContext().init(context);
    return Scaffold(
      body: Obx(
        () => leaveScreenController.loadingFirst.value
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
                                      leaveScreenController.leaveForm.value
                                          ? Get.back()
                                          : leaveScreenController
                                              .leaveForm.value = true;
                                    },
                                  ),
                                ),
                                SizedBox(
                                  width: Get.width * 0.20,
                                ),
                                const Text(
                                  'Leaves',
                                  style: TextStyle(
                                      color: white,
                                      fontWeight: FontWeight.w500,
                                      fontSize: 19.0),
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
                                  horizontal: Get.width * 0.03),
                              child: Obx(
                                () => Visibility(
                                  visible:
                                      leaveScreenController.leaveForm.value,
                                  replacement: leave(context),
                                  child: Column(children: [
                                    SizedBox(
                                      height: Get.height * 0.03,
                                    ),
                                    ListTile(
                                      leading: const Text(
                                        'Leave Request',
                                        style: TextStyle(
                                            fontWeight: FontWeight.bold,
                                            fontSize: 16.0),
                                      ),
                                      trailing: ElevatedButton(
                                          style: const ButtonStyle(
                                              shape: MaterialStatePropertyAll(
                                                  RoundedRectangleBorder(
                                                      borderRadius:
                                                          BorderRadius.all(
                                                              Radius.circular(
                                                                  5.0)))),
                                              backgroundColor:
                                                  MaterialStatePropertyAll(
                                                      darkBlue)),
                                          onPressed: () {
                                            leaveScreenController
                                                .leaveForm.value = false;
                                          },
                                          child: const Text(
                                            'ASK FOR LEAVE',
                                            style: TextStyle(
                                                color: white,
                                                fontWeight: FontWeight.w600),
                                          )),
                                    ),
                                    leaveScreenController.leaveList.isEmpty
                                        ? Center(
                                            heightFactor: Get.height * 0.03,
                                            child: const Text(
                                              'No Leave Data',
                                              style: TextStyle(
                                                  fontWeight: FontWeight.bold),
                                            ),
                                          )
                                        : ListView.builder(
                                            shrinkWrap: true,
                                            reverse: true,
                                            physics: const ScrollPhysics(),
                                            itemCount: leaveScreenController
                                                .leaveList.length,
                                            itemBuilder: (context, index) {
                                              return ListTile(
                                                contentPadding:
                                                    EdgeInsets.symmetric(
                                                        vertical: 5.0,
                                                        horizontal:
                                                            Get.width * 0.03),
                                                leading: Column(
                                                  crossAxisAlignment:
                                                      CrossAxisAlignment.start,
                                                  children: [
                                                    Text(
                                                      leaveScreenController
                                                          .leaveList[index]
                                                          .requestType,
                                                      style: const TextStyle(
                                                          fontWeight:
                                                              FontWeight.w600,
                                                          fontSize: 16.0),
                                                    ),
                                                    Text(
                                                      '${leaveScreenController.leaveList[index].startDate} -${leaveScreenController.leaveList[index].endDate}',
                                                      style: TextStyle(
                                                          color: black
                                                              .withOpacity(0.6),
                                                          fontSize: 14.0),
                                                    ),
                                                  ],
                                                ),
                                                trailing: Text(
                                                  getStatus(
                                                      leaveScreenController
                                                          .leaveList[index]
                                                          .status),
                                                  style: TextStyle(
                                                      color: colorsStatus(
                                                          leaveScreenController
                                                              .leaveList[index]
                                                              .status),
                                                      fontWeight:
                                                          FontWeight.w600,
                                                      fontSize: 15.0),
                                                ),
                                              );
                                            },
                                          )
                                  ]),
                                ),
                              ),
                            ),
                          )
                        ],
                      ),
                    ),
                  ),
                  Obx(
                    () => leaveScreenController.loading.value
                        ? Container(
                            height: Get.height,
                            width: Get.width,
                            color: black.withOpacity(0.3),
                            child: Center(
                              child: LoadingAnimationWidget.halfTriangleDot(
                                  color: blue, size: Get.width * 0.14),
                            ),
                          )
                        : const SizedBox(),
                  )
                ],
              ),
      ),
    );
  }

  Widget leave(BuildContext context) {
    return SingleChildScrollView(
      child: Form(
        key: leaveScreenController.form,
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: Get.width * 0.05),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(
                height: Get.height * 0.05,
              ),
              const Text(
                'Type*',
                style: TextStyle(fontSize: 16.0, fontWeight: FontWeight.bold),
              ),
              SizedBox(
                height: Get.height * 0.015,
              ),
              Container(
                width: double.infinity,
                padding: const EdgeInsets.only(left: 15.0, right: 15.0),
                decoration: BoxDecoration(
                  border: Border.all(color: grey),
                  borderRadius: BorderRadius.circular(5.0),
                ),
                child: Obx(
                  () => DropdownButton(
                    hint: const Text(
                      'SelectType',
                      style: TextStyle(color: grey),
                    ),
                    isExpanded: true,
                    iconSize: 30.0,
                    underline: Container(),
                    iconEnabledColor: Colors.black,
                    items: leaveScreenController.requestItem.map((String item) {
                      return DropdownMenuItem(
                        value: item,
                        child: Text(item,
                            style:
                                const TextStyle(fontWeight: FontWeight.w500)),
                      );
                    }).toList(),
                    onChanged: (value) {
                      leaveScreenController.select.value = value!;
                    },
                    value: leaveScreenController.select.value.isNotEmpty
                        ? leaveScreenController.select.value
                        : null,
                  ),
                ),
              ),
              SizedBox(
                height: Get.height * 0.035,
              ),
              const Text(
                'From:',
                style: TextStyle(fontSize: 16.0, fontWeight: FontWeight.bold),
              ),
              SizedBox(
                height: Get.height * 0.015,
              ),
              Container(
                width: double.infinity,
                padding: const EdgeInsets.only(left: 15.0),
                decoration: BoxDecoration(
                  border: Border.all(color: Colors.grey),
                  borderRadius: BorderRadius.circular(5.0),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      leaveScreenController.startDate.value,
                      style: const TextStyle(
                          fontSize: 15.0,
                          fontWeight: FontWeight.w500,
                          color: grey),
                    ),
                    IconButton(
                      onPressed: () {
                        showDatePicker(
                                context: context,
                                initialDate: DateTime.now(),
                                firstDate: DateTime.now(),
                                lastDate: DateTime(2101))
                            .then((date) {
                          if (date != null) {
                            leaveScreenController.startDate.value =
                                DateFormat("yyyy/MM/dd").format(date);
                          }
                        });
                      },
                      icon: const Icon(Icons.calendar_month_rounded),
                    ),
                  ],
                ),
              ),
              SizedBox(
                height: Get.height * 0.035,
              ),
              const Text(
                'To:',
                style: TextStyle(fontSize: 16.0, fontWeight: FontWeight.bold),
              ),
              SizedBox(
                height: Get.height * 0.015,
              ),
              Container(
                width: double.infinity,
                padding: const EdgeInsets.only(left: 15.0),
                decoration: BoxDecoration(
                  border: Border.all(color: Colors.grey),
                  borderRadius: BorderRadius.circular(5.0),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      leaveScreenController.endDate.value,
                      style: const TextStyle(
                          fontSize: 15.0,
                          fontWeight: FontWeight.w500,
                          color: grey),
                    ),
                    IconButton(
                      onPressed: () {
                        showDatePicker(
                                context: context,
                                initialDate: DateTime.now(),
                                firstDate: DateTime.now(),
                                lastDate: DateTime(2101))
                            .then((date) {
                          if (date != null) {
                            leaveScreenController.endDate.value =
                                DateFormat("yyyy/MM/dd").format(date);
                          }
                        });
                      },
                      icon: const Icon(Icons.calendar_month_rounded),
                    ),
                  ],
                ),
              ),
              SizedBox(
                height: Get.height * 0.035,
              ),
              const Text(
                'Reason',
                style: TextStyle(fontSize: 16.0, fontWeight: FontWeight.bold),
              ),
              SizedBox(
                height: Get.height * 0.015,
              ),
              Container(
                width: double.infinity,
                height: Get.height * 0.15,
                padding: const EdgeInsets.only(left: 15.0),
                decoration: BoxDecoration(
                  border: Border.all(color: grey),
                  borderRadius: BorderRadius.circular(5.0),
                ),
                child: TextFormField(
                  validator: (value) {
                    if (value == '') {
                      Toast.show(
                        'Enter Reason',
                        gravity: Toast.bottom,
                        textStyle:
                            const TextStyle(color: black, fontSize: 15.0),
                        backgroundColor: white,
                        duration: 3,
                      );
                      return '';
                    } else {
                      return null;
                    }
                  },
                  controller: leaveScreenController.reason,
                  decoration: const InputDecoration(
                    hintText: 'Enter the reason',
                    hintStyle: TextStyle(color: grey, fontSize: 14.0),
                    errorBorder: InputBorder.none,
                    focusedBorder: OutlineInputBorder(
                      borderSide: BorderSide.none,
                    ),
                  ),
                  maxLines: 10,
                ),
              ),
              SizedBox(
                height: Get.height * 0.1,
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  SizedBox(
                    width: Get.width * 0.4,
                    child: OutlinedButton(
                      onPressed: () {},
                      style: OutlinedButton.styleFrom(
                          side: const BorderSide(color: darkBlue, width: 1.5),
                          backgroundColor: background,
                          shape: const RoundedRectangleBorder(
                              borderRadius:
                                  BorderRadius.all(Radius.circular(5.0)))),
                      child: const Text(
                        'CANCEL',
                        style: TextStyle(color: darkBlue),
                      ),
                    ),
                  ),
                  SizedBox(
                    width: Get.width * 0.4,
                    child: ElevatedButton(
                        style: const ButtonStyle(
                            shape: MaterialStatePropertyAll(
                                RoundedRectangleBorder(
                                    borderRadius: BorderRadius.all(
                                        Radius.circular(5.0)))),
                            backgroundColor:
                                MaterialStatePropertyAll(darkBlue)),
                        onPressed: () {
                          leaveScreenController.sendLeaveRequest();
                        },
                        child: const Text('SUBMIT',
                            style: TextStyle(color: white))),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
