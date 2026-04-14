import 'package:get/get.dart';
import 'package:hr_portal_new_ui_flutter/model/attendance_model.dart';
import 'package:hr_portal_new_ui_flutter/sevice/api_service.dart';
import 'package:intl/intl.dart';

class AttendanceController extends GetxController {
  RxBool loading = false.obs;
  RxString month = DateFormat('MMMM-yyyy').format(DateTime.now()).obs;
  String apiMonth = DateFormat("M,yyyy").format(DateTime.now());
  RxList<AttendanceList> attendanceList = <AttendanceList>[].obs;

  @override
  void onInit() {
    super.onInit();
  getAttendance();
  }

  Future<void> getAttendance() async {
    loading(true);
    attendanceList.value=await ApiService.attendanceGet(apiMonth);
    loading(false);

  }
}
