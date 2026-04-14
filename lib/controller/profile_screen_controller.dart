import 'package:get/get.dart';
import 'package:hr_portal_new_ui_flutter/model/profile_model.dart';
import 'package:hr_portal_new_ui_flutter/sevice/api_service.dart';
import 'package:shared_preferences/shared_preferences.dart';

class ProfileScreenController extends GetxController {
  late ProfileModel? profileModel;
  RxBool loading = true.obs;

  @override
  Future<void> onInit() async {
    super.onInit();
    profileModel = await ApiService.getProfile();
    loading(false);
    SharedPreferences sharedPreferences = await SharedPreferences.getInstance();
    sharedPreferences.setString('userId', profileModel!.id.toString());
  }
}
