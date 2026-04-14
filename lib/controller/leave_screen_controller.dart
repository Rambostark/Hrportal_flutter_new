import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';
import 'package:hr_portal_new_ui_flutter/model/leave_model.dart';
import 'package:hr_portal_new_ui_flutter/sevice/api_service.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:toast/toast.dart';
import '../constants/colors.dart';

class LeaveScreenController extends GetxController {
  final requestItem = ['Personal Leave', 'Comp Off'];
  var select = ''.obs;
  RxBool leaveForm = true.obs;
  RxString startDate = 'Start Date'.obs;
  RxString endDate = 'End Date'.obs;
  TextEditingController reason = TextEditingController();
  GlobalKey<FormState> form = GlobalKey<FormState>();
  String? userId;
  RxBool loadingFirst = false.obs;
  RxBool loading = false.obs;
  RxList<LeaveModel> leaveList = <LeaveModel>[].obs;
  @override
  Future<void> onInit() async {
    super.onInit();
    fetchLeaveData();
    SharedPreferences sharedPreferences = await SharedPreferences.getInstance();
    userId = sharedPreferences.getString('userId');
  }

  Future<void> sendLeaveRequest() async {
    if (select.value == '') {
      return Toast.show(
        'Select Type',
        gravity: Toast.bottom,
        textStyle: const TextStyle(color: black, fontSize: 15.0),
        backgroundColor: white,
        duration: 3,
      );
    } else if (startDate.value == 'Start Date') {
      return Toast.show(
        'Choose Start Date',
        gravity: Toast.bottom,
        textStyle: const TextStyle(color: black, fontSize: 15.0),
        backgroundColor: white,
        duration: 3,
      );
    } else if (endDate.value == 'End Date') {
      return Toast.show(
        'Choose End Date',
        gravity: Toast.bottom,
        textStyle: const TextStyle(color: black, fontSize: 15.0),
        backgroundColor: white,
        duration: 3,
      );
    } else {
      if (form.currentState!.validate()) {
        loading(true);
        await ApiService.sendLeaveRequest(LeaveRequest(
            userId: userId!,
            startDate: startDate.value,
            endDate: endDate.value,
            noOfDays: '0',
            reason: reason.text,
            requestType: select.value));
        await fetchLeaveData();
        startDate.value = 'Start Date';
        endDate.value = 'End Date';
        reason = TextEditingController(text: '');
        select.value = '';
        loading(false);
      }
    }
  }

  Future<void> fetchLeaveData() async {
    //loadingFirst(true);
    leaveList.value = (await ApiService.leaveList())!;
    // loadingFirst(false);
  }
}
