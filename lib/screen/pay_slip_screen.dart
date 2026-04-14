import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:hr_portal_new_ui_flutter/controller/payslip_controller.dart';
import 'package:intl/intl.dart';
import 'package:loading_animation_widget/loading_animation_widget.dart';
import 'package:toast/toast.dart';
import '../constants/colors.dart';
import '../packages/internet/internet_popup.dart';

class PaySlipScreen extends StatelessWidget {
  PaySlipScreen({super.key});
  final PayslipController payslipController = Get.put(PayslipController());

  @override
  Widget build(BuildContext context) {
    InternetPopup().initialize(context: context);
    ToastContext().init(context);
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
                          onTap: () {
                            Get.back();
                          },
                          child: const Icon(
                            Icons.arrow_back,
                            color: white,
                          ),
                        ),
                        SizedBox(
                          width: Get.width * 0.21,
                        ),
                        const Text(
                          'PAY SLIP',
                          style: TextStyle(
                              color: white,
                              fontWeight: FontWeight.bold,
                              fontSize: 18.0),
                        )
                      ],
                    ),
                  ),
                  Container(
                    width: Get.width,
                    height: Get.height,
                    decoration: const BoxDecoration(
                        color: background,
                        borderRadius: BorderRadius.only(
                            topLeft: Radius.circular(25),
                            topRight: Radius.circular(25))),
                    child: Padding(
                        padding:
                            EdgeInsets.symmetric(horizontal: Get.width * 0.05),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            SizedBox(
                              height: Get.height * 0.04,
                            ),
                            const Text(
                              'Choose Month & Year',
                              style: TextStyle(
                                  fontWeight: FontWeight.bold, fontSize: 15.0),
                            ),
                            SizedBox(
                              height: Get.height * 0.04,
                            ),
                            SizedBox(
                              height: Get.height * 0.085,
                              width: Get.width,
                              child: CupertinoDatePicker(
                                onDateTimeChanged: (value) {
                                  payslipController.month =
                                      DateFormat("yyyy-MM").format(value);
                                },
                                initialDateTime: DateTime(DateTime.now().year,
                                    DateTime.now().month - 1, 1),
                                minimumDate: DateTime(2023),
                                maximumDate: DateTime(DateTime.now().year,
                                    DateTime.now().month - 1, 1),
                                mode: CupertinoDatePickerMode.monthYear,
                              ),
                            ),
                            SizedBox(
                              height: Get.height * 0.06,
                            ),
                            Center(
                              child: ElevatedButton(
                                  onPressed: () {
                                    payslipController.downloadPdf();
                                  },
                                  style: const ButtonStyle(
                                      shape: MaterialStatePropertyAll(
                                          RoundedRectangleBorder(
                                              borderRadius: BorderRadius.all(
                                                  Radius.circular(5.0)))),
                                      backgroundColor:
                                          MaterialStatePropertyAll(darkBlue)),
                                  child: const Text(
                                    'GENERATE',
                                    style: TextStyle(color: white),
                                  )),
                            )
                          ],
                        )),
                  ),
                ],
              ),
            ),
          ),
          Obx(() => payslipController.loading.value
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
