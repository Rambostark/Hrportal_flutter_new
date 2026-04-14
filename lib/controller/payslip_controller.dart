import 'dart:io';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:hr_portal_new_ui_flutter/sevice/api_service.dart';
import 'package:http/http.dart';
import 'package:intl/intl.dart';
import 'package:toast/toast.dart';
import '../constants/colors.dart';

class PayslipController extends GetxController {
  String? pdfUrl;
  String month = DateFormat("yyyy-MM").format(DateTime.now());
  RxBool loading = false.obs;
  Future<void> downloadPdf() async {
    loading(true);
    pdfUrl = await ApiService.getPayslip(month);
    loading(false);
    if (pdfUrl != '') {
      final response = await get(Uri.parse(pdfUrl!));
      if (response.statusCode == 200) {
        final File file =
            File('/storage/emulated/0/Download/$month-payslip.pdf');
        await file.writeAsBytes(response.bodyBytes);
        Toast.show(
          'Payslip Download Succesfully',
          gravity: Toast.bottom,
          textStyle: const TextStyle(color: black, fontSize: 15.0),
          backgroundColor: white,
          duration: 3,
        );
      } else {
        Toast.show(
          ' Failed to download Payslip',
          gravity: Toast.bottom,
          textStyle: const TextStyle(color: black, fontSize: 15.0),
          backgroundColor: white,
          duration: 3,
        );
      }
    } else {
      Toast.show(
        'No Data Found',
        gravity: Toast.bottom,
        textStyle: const TextStyle(color: black, fontSize: 15.0),
        backgroundColor: white,
        duration: 3,
      );
    }
  }
}
