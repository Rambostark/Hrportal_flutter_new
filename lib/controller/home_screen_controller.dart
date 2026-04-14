import 'dart:convert';
import 'dart:io';
import 'dart:math';
import 'dart:typed_data';
import 'package:app_settings/app_settings.dart';
import 'package:flutter/material.dart';
import 'package:flutter_image_compress/flutter_image_compress.dart';
import 'package:geocoding/geocoding.dart';
import 'package:geolocator/geolocator.dart';
import 'package:get/get.dart';
import 'package:hr_portal_new_ui_flutter/model/get_attendance_model.dart';
import 'package:hr_portal_new_ui_flutter/model/tasklist_model.dart';
import 'package:hr_portal_new_ui_flutter/sevice/api_service.dart';
import 'package:image_picker/image_picker.dart';
import 'package:intl/intl.dart';
import 'package:ntp/ntp.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../constants/colors.dart';

class HomeScreenController extends GetxController {
  bool serviceStatus = false;
  bool hasPermission = false;
  late LocationPermission permission;
  late SharedPreferences sharedPreferences;
  RxString role = ''.obs;
  late Profile? profile;
  Rx<Attendance> attendance = Attendance().obs;
  RxBool loading = true.obs;
  RxBool clickLoading = false.obs;
  RxBool checkInCheck = true.obs;
  RxBool checkOut = false.obs;
  RxBool add = false.obs;
  RxBool breakButton = true.obs;
  RxBool lunchButton = true.obs;
  RxBool completeLunch = false.obs;
  RxBool completeBreak = false.obs;
  RxBool lunchTime = false.obs;
  RxBool breakTime = false.obs;
  RxBool breakTime3 = false.obs;
  RxBool breakTime4 = false.obs;
  RxBool breakTime5 = false.obs;
  RxBool breakTime6 = false.obs;
  String date = '', time = '';

  ///camera
  late File photoFile;
  late String photoBase64;

  ///multiple checkin
  late int random;
  RxList<Widget> addedLayouts = <Widget>[].obs;
  RxBool checkoutBtn = false.obs;
  String extraCheckinTime = '';
  String extraRandomId = '';
  String extraCheckinAddress = '';

  ///location
  late String projectId;
  late String reason;

  ///break
  int idForUpdate = 0;
  String dateForUpdate = '';
  String checkinTimeForUpdate = '';
  String checkoutTimeForUpdate = '';
  String reasonForUpdate = '';
  String breakForUpdate = '';
  String lunchFotUpdate = '';
  String break3ForUpdate = '';
  String break4ForUpdate = '';
  String break5ForUpdate = '';
  String break6ForUpdate = '';
  late String breakTimeWithEnd;

  late Position position;
  String long = "", lat = "", date1 = '', distance = '', difference = '';
  late String projectLate;
  late String projectLang;
  late String projectAllowedDistance;
  bool forBreakGps = true;
  String address = '';

  ///TextController
  TextEditingController workStatus = TextEditingController();

  @override
  Future<void> onInit() async {
    super.onInit();
    await getSharedData();
    await serverTime();
    profile = await ApiService.fetchDetail();
    attendance.value = await ApiService.getCheckinData();
    if (attendance.value.response != 'No') {
      if (attendance.value.lunchTime != null &&
          attendance.value.lunchTime != '' &&
          attendance.value.current_status != 'lunchIn') {
        completeLunch(true);
      }
      if (attendance.value.breakTime6 != null &&
          attendance.value.breakTime6 != '' &&
          attendance.value.current_status != 'break6In') {
        completeBreak(true);
      }
      if (attendance.value.lunchTime != null &&
          attendance.value.lunchTime != '') {
        lunchTime(true);
      }
      if (attendance.value.breakTime != null &&
          attendance.value.breakTime != '') {
        breakTime(true);
      }
      if (attendance.value.breakTime3 != null &&
          attendance.value.breakTime3 != '') {
        breakTime3(true);
      }
      if (attendance.value.breakTime4 != null &&
          attendance.value.breakTime4 != '') {
        breakTime4(true);
      }
      if (attendance.value.breakTime5 != null &&
          attendance.value.breakTime5 != '') {
        breakTime5(true);
      }
      if (attendance.value.breakTime6 != null &&
          attendance.value.breakTime6 != '') {
        breakTime6(true);
      }
      if (attendance.value.current_status == 'breakIn' ||
          attendance.value.current_status == 'break3In' ||
          attendance.value.current_status == 'break4In' ||
          attendance.value.current_status == 'break5In' ||
          attendance.value.current_status == 'break6In') {
        breakButton(false);
      } else {
        breakButton(true);
      }
      attendance.value.current_status == 'lunchIn'
          ? lunchButton(false)
          : lunchButton(true);
      checkInCheck(false);
      checkOut(true);
      add(true);
      if (attendance.value.total_hours != null &&
          attendance.value.total_hours != '') {
        completeBreak(true);
        completeLunch(true);
        checkOut(false);
        add(false);
      }
    } else {
      checkInCheck(true);
    }
    await multipleCheck();
    projectLang = profile!.point1;
    projectLate = profile!.point2;
    projectAllowedDistance = profile!.distance;
    projectId = profile!.projectId.toString();
    loading(false);

    ///break
  }

  Future<bool> checkGpsForEnter() async {
    serviceStatus = await Geolocator.isLocationServiceEnabled();
    if (serviceStatus) {
      permission = await Geolocator.checkPermission();

      if (permission == LocationPermission.denied) {
        permission = await Geolocator.requestPermission();
        if (permission == LocationPermission.denied) {
        } else if (permission == LocationPermission.deniedForever) {
        } else {
          hasPermission = true;
        }
      } else {
        hasPermission = true;
      }

      if (hasPermission) {
        return true;
      }
    } else {
      AppSettings.openAppSettings(type: AppSettingsType.location);
    }
    return false;
  }

  Future<void> getSharedData() async {
    sharedPreferences = await SharedPreferences.getInstance();
    role.value = sharedPreferences.getString('role')!;
  }

  Future<void> serverTime() async {
    late DateTime myTime;
    myTime = await NTP.now();
    date = DateFormat('yyyy-MM-dd').format(myTime);
    time = DateFormat("h:mm a").format(myTime);
  }

  Future<void> openCamera(bool gps) async {
    final ImagePicker picker = ImagePicker();
    final pickedFile = await picker.pickImage(source: ImageSource.camera);

    if (pickedFile != null) {
      photoFile = File(pickedFile.path);
      showDialogImage(gps);
    } else {}
  }

  void showDialogImage(bool checkin) {
    Get.defaultDialog(
      title: '',
      titlePadding: const EdgeInsets.all(0),
      contentPadding: const EdgeInsets.all(10),
      radius: 5,
      //AlertDialog(

      content: Image.file(
        photoFile,
        width: 200,
        height: 200,
        fit: BoxFit.cover,
      ),
      actions: [
        Center(
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              ElevatedButton(
                  style: const ButtonStyle(
                      shape: MaterialStatePropertyAll(RoundedRectangleBorder(
                          borderRadius:
                              BorderRadius.all(Radius.circular(5.0)))),
                      backgroundColor: MaterialStatePropertyAll(darkBlue)),
                  onPressed: () {
                    Get.back();
                    openCamera(true);
                  },
                  child: const Text('Retake', style: TextStyle(color: white))),
              ElevatedButton(
                  style: const ButtonStyle(
                      shape: MaterialStatePropertyAll(RoundedRectangleBorder(
                          borderRadius:
                              BorderRadius.all(Radius.circular(5.0)))),
                      backgroundColor: MaterialStatePropertyAll(darkBlue)),
                  onPressed: () async {
                    if (checkin) {
                      bool result = await checkGpsForEnter();
                      if (result) {
                        clickLoading(true);
                        Get.back();
                        await getLocation();
                        clickLoading(false);
                      }
                      //checkGpsForEnter();
                    } else {
                      Get.back();
                      clickLoading(true);
                      await checkinBtnFunctionExtra();
                      clickLoading(false);
                    }
                  },
                  child: const Text('Done', style: TextStyle(color: white))),
            ],
          ),
        )
      ],
    );
  }

  Future<void> checkinBtnFunction() async {
    await serverTime();
    getLocationForBreak();
    // await checkGpsForBreak();
    Uint8List? bytes = await compressFile(photoFile);
    photoBase64 = base64.encode(bytes!);
    random = await generateThreeDigitRandomNumber();
    Attendance attendance11 = Attendance(
      date: date,
      point_1: long,
      point_2: lat,
      distance: distance,
      address: address,
      difference: difference,
      extra_checkin: time,
      extra_checkout: '8.00 PM',
      extra_current_status: 'Multiple_Checkin',
      reason: '',
      extra_photo: photoBase64,
      random_id: random.toString(),
      extra_total_hours: '',
      projectId: attendance.value.projectId,
      extra_checkout_address: '',
      extra_checkin_address: address,
    );

    // await ApiService.attendanceForMultilpleCheckin(idForUpdate, attendance11);
    // await ApiService.getMultipleLocation().then(
    //   (value) => {
    //     if (value != null)
    //       {
    //         addedLayouts.clear(),
    //         for (int i = 0; i < value.multipleCheckin!.length; i++)
    //           {
    //             addedLayouts.add(_buildNewLayout(value.multipleCheckin![i])),
    //           }
    //       }
    //   },
    // );
    //await getCheckinDataForStream();
    Get.back(); // Close the dialog
  }

  Future<Uint8List?> compressFile(File file) async {
    Uint8List? result = await FlutterImageCompress.compressWithFile(
      file.absolute.path,
      minWidth: 2300,
      minHeight: 1500,
      quality: 10,
    );
    return result!;
  }

  Future<int> generateThreeDigitRandomNumber() async {
    Random random = Random();
    return (random.nextInt(900) + 100);
  }

  getLocation() async {
    position = await Geolocator.getCurrentPosition(
        desiredAccuracy: LocationAccuracy.high);
    long = position.longitude.toString();
    lat = position.latitude.toString();
    double distanceInMeters = Geolocator.distanceBetween(
        double.parse(projectLang),
        double.parse(projectLate),
        position.latitude,
        position.longitude);
    final roundDistace = (distanceInMeters.round());
    distance = roundDistace.toStringAsFixed(0);
    difference =
        (int.parse(distance) - int.parse(projectAllowedDistance)).toString();
    if (forBreakGps) {
      if (roundDistace > int.parse(projectAllowedDistance)) {
        //Get.back();
        await showDistanceDialog(roundDistace.toStringAsFixed(0));
      } else {
        Uint8List? bytes = await compressFile(photoFile);
        photoBase64 = base64.encode(bytes!);
        await serverTime();
        Attendance attendanceLocal = Attendance(
            projectId: projectId,
            date: date,
            checkinTime: time,
            checkoutTime: '8.00PM',
            reason: reason,
            point_1: long,
            point_2: lat,
            distance: roundDistace.toStringAsFixed(0),
            difference: difference,
            current_status: 'Checkin',
            breakTime: '',
            lunchTime: '',
            breakTime3: '',
            breakTime4: '',
            breakTime5: '',
            breakTime6: '',
            total_hours: '',
            photo: photoBase64,
            address: address);
        Future<void> atten =
            ApiService.attendance(0, attendanceLocal).then((value) async {
          attendance.value = await ApiService.getCheckinData();
          if (attendance.value.response != 'No') {
            checkInCheck(false);
            checkOut(true);
            add(true);
          } else {
            checkInCheck(true);
          }
          // attenda = ApiService.getCheckinData(),
          // visibilityControllerCheckIn = false,
          // visibilityController = true,
          // setState(() {}),
          // Navigator.of(context).pop(),
        });
      }
    }
    final coordinates =
        await placemarkFromCoordinates(position.latitude, position.longitude);
    Placemark placemark = coordinates[0];
    String place =
        ' ${coordinates[0].street}, ${coordinates[0].thoroughfare}, ${coordinates[0].locality}.';
    address = place.toString();
  }

  Future<void> showDistanceDialog(String distance) async {
    GlobalKey<FormState> form = GlobalKey();
    Get.defaultDialog(
      contentPadding: const EdgeInsets.all(20),
      radius: 5,
      title: 'Attention',
      titleStyle: const TextStyle(color: Colors.redAccent),
      content: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
              'You are currently located $distance meters away from destination'),
          const SizedBox(height: 5.0),
          const Center(child: Text('Do You want to check in ?')),
          const SizedBox(height: 5.0),
          TextField(
            decoration: const InputDecoration(
              border: OutlineInputBorder(
                  borderSide: BorderSide(color: Colors.grey)),
              labelText: 'Enter a Reason',
              counterText: '',
              hintStyle: TextStyle(color: Colors.grey),
            ),
            onChanged: (value) {
              reason = value;
            },
          )
        ],
      ),
      actions: [
        ElevatedButton(
            style: const ButtonStyle(
                shape: MaterialStatePropertyAll(RoundedRectangleBorder(
                    borderRadius: BorderRadius.all(Radius.circular(5.0)))),
                backgroundColor: MaterialStatePropertyAll(darkBlue)),
            onPressed: () async {
              Uint8List? bytes = await compressFile(photoFile);
              photoBase64 = base64.encode(bytes!);
              await serverTime();
              Attendance attendanceLocal = Attendance(
                projectId: projectId,
                date: date,
                checkinTime: time,
                checkoutTime: '8.00PM',
                reason: reason,
                point_1: long,
                point_2: lat,
                distance: distance,
                difference: difference,
                current_status: 'Checkin',
                photo: photoBase64,
                breakTime: '',
                lunchTime: '',
                breakTime3: '',
                breakTime4: '',
                breakTime5: '',
                breakTime6: '',
                total_hours: '',
                address: address,
              );
              Get.back();
              clickLoading(true);

              await ApiService.attendance(0, attendanceLocal);
              attendance.value = await ApiService.getCheckinData();

              if (attendance.value.response != 'No') {
                checkOut(true);
                add(true);
                checkInCheck(false);
              } else {
                checkInCheck(true);
              }
              clickLoading(false);

              // Navigator.pop(Get.overlayContext);
              // attenda = ApiService.getCheckinData();
              // visibilityControllerCheckIn = false;
              // visibilityController = true;
              // setState(() {});
              // Navigator.pop(Get.overlayContext);
            },
            child: const Text('CHECK-IN', style: TextStyle(color: white))),
        // ElevatedButton(
        //   onPressed: () async {
        //     Get.dialog(
        //       AlertDialog(
        //         backgroundColor: Colors.white,
        //         content: Column(
        //           mainAxisSize: MainAxisSize.min,
        //           children: [
        //             LoadingAnimationWidget.staggeredDotsWave(
        //               color: Colors.deepPurpleAccent,
        //               size: 50,
        //             ),
        //           ],
        //         ),
        //       ),
        //     );
        //
        //
        //   },
        //   style: ButtonStyle(
        //     backgroundColor: MaterialStateProperty.all(Colors.blueAccent),
        //   ),
        //   child: Text('Checkin'),
        // ),
      ],
    );
  }

  Future<void> takeBreak(String breakOrLunch, bool startOrStop) async {
    await checkGpsForEnter();
    await serverTime();
    int breakNumber = 0;
    String currentStatus = '';
    if (breakOrLunch == 'break') {
      if (attendance.value.current_status == 'breakIn' ||
          attendance.value.breakTime == null) {
        breakNumber = 1;
        if (startOrStop) {
          currentStatus = 'breakIn';
        } else {
          breakTimeWithEnd = attendance.value.breakTime!;
          currentStatus = 'breakOut';
        }
      } else if (attendance.value.current_status == 'break3In' ||
          attendance.value.breakTime3 == null) {
        breakNumber = 3;
        if (startOrStop) {
          currentStatus = 'break3In';
        } else {
          breakTimeWithEnd = attendance.value.breakTime3!;
          currentStatus = 'break3Out';
        }
      } else if (attendance.value.current_status == 'break4In' ||
          attendance.value.breakTime4 == null) {
        breakNumber = 4;
        if (startOrStop) {
          currentStatus = 'break4In';
        } else {
          breakTimeWithEnd = attendance.value.breakTime4!;
          currentStatus = 'break4Out';
        }
      } else if (attendance.value.current_status == 'break5In' ||
          attendance.value.breakTime5 == null) {
        breakNumber = 5;
        if (startOrStop) {
          currentStatus = 'break5In';
        } else {
          breakTimeWithEnd = attendance.value.breakTime5!;
          currentStatus = 'break5Out';
        }
      } else if (attendance.value.current_status == 'break6In' ||
          attendance.value.breakTime6 == null) {
        breakNumber = 6;
        if (startOrStop) {
          currentStatus = 'break6In';
        } else {
          breakTimeWithEnd = attendance.value.breakTime6!;
          currentStatus = 'break6Out';
          completeBreak(true);
        }
      }
    } else {
      if (attendance.value.current_status == 'lunchIn' ||
          attendance.value.lunchTime == null ||
          attendance.value.lunchTime == "") {
        breakNumber = 2;
        if (startOrStop) {
          currentStatus = 'lunchIn';
        } else {
          breakTimeWithEnd = attendance.value.lunchTime!;
          currentStatus = 'lunchOut';
          completeLunch(true);
        }
      }
    }
    startOrStop
        ? breakTimeWithEnd = time
        : breakTimeWithEnd = '$breakTimeWithEnd-$time';
    switch (breakNumber) {
      case 1:
        clickLoading(true);
        await getLocationForBreak();
        await getBreak(
            attendance.value.projectId!,
            attendance.value.date!,
            long,
            lat,
            distance,
            address,
            difference,
            breakTimeWithEnd,
            attendance.value.lunchTime == null
                ? ''
                : attendance.value.lunchTime!,
            attendance.value.breakTime3 == null
                ? ''
                : attendance.value.breakTime3!,
            attendance.value.breakTime4 == null
                ? ''
                : attendance.value.breakTime4!,
            attendance.value.breakTime5 == null
                ? ''
                : attendance.value.breakTime5!,
            attendance.value.breakTime6 == null
                ? ''
                : attendance.value.breakTime6!,
            attendance.value.checkinTime!,
            attendance.value.checkoutTime!,
            attendance.value.reason!,
            currentStatus);
        breakTime(true);
        breakButton.value == true ? breakButton(false) : breakButton(true);
        clickLoading(false);
        break;
      case 2:
        clickLoading(true);
        await getLocationForBreak();
        await getBreak(
            attendance.value.projectId!,
            attendance.value.date!,
            long,
            lat,
            distance,
            address,
            difference,
            attendance.value.breakTime == null
                ? ''
                : attendance.value.breakTime!,
            breakTimeWithEnd,
            attendance.value.breakTime3 == null
                ? ''
                : attendance.value.breakTime3!,
            attendance.value.breakTime4 == null
                ? ''
                : attendance.value.breakTime4!,
            attendance.value.breakTime5 == null
                ? ''
                : attendance.value.breakTime5!,
            attendance.value.breakTime6 == null
                ? ''
                : attendance.value.breakTime6!,
            attendance.value.checkinTime!,
            attendance.value.checkoutTime!,
            attendance.value.reason!,
            currentStatus);
        lunchTime(true);
        lunchButton.value == true ? lunchButton(false) : lunchButton(true);
        clickLoading(false);
        break;
      case 3:
        clickLoading(true);
        await getLocationForBreak();
        await getBreak(
            attendance.value.projectId!,
            attendance.value.date!,
            long,
            lat,
            distance,
            address,
            difference,
            attendance.value.breakTime == null
                ? ''
                : attendance.value.breakTime!,
            attendance.value.lunchTime == null
                ? ''
                : attendance.value.lunchTime!,
            breakTimeWithEnd,
            attendance.value.breakTime4 == null
                ? ''
                : attendance.value.breakTime4!,
            attendance.value.breakTime5 == null
                ? ''
                : attendance.value.breakTime5!,
            attendance.value.breakTime6 == null
                ? ''
                : attendance.value.breakTime6!,
            attendance.value.checkinTime!,
            attendance.value.checkoutTime!,
            attendance.value.reason!,
            currentStatus);
        breakTime3(true);

        breakButton.value == true ? breakButton(false) : breakButton(true);
        clickLoading(false);
        break;
      case 4:
        clickLoading(true);
        await getLocationForBreak();
        await getBreak(
            attendance.value.projectId!,
            attendance.value.date!,
            long,
            lat,
            distance,
            address,
            difference,
            attendance.value.breakTime == null
                ? ''
                : attendance.value.breakTime!,
            attendance.value.lunchTime == null
                ? ''
                : attendance.value.lunchTime!,
            attendance.value.breakTime3 == null
                ? ''
                : attendance.value.breakTime3!,
            breakTimeWithEnd,
            attendance.value.breakTime5 == null
                ? ''
                : attendance.value.breakTime5!,
            attendance.value.breakTime6 == null
                ? ''
                : attendance.value.breakTime6!,
            attendance.value.checkinTime!,
            attendance.value.checkoutTime!,
            attendance.value.reason!,
            currentStatus);
        breakTime4(true);

        breakButton.value == true ? breakButton(false) : breakButton(true);
        clickLoading(false);
        break;
      case 5:
        clickLoading(true);
        await getLocationForBreak();
        await getBreak(
            attendance.value.projectId!,
            attendance.value.date!,
            long,
            lat,
            distance,
            address,
            difference,
            attendance.value.breakTime == null
                ? ''
                : attendance.value.breakTime!,
            attendance.value.lunchTime == null
                ? ''
                : attendance.value.lunchTime!,
            attendance.value.breakTime3 == null
                ? ''
                : attendance.value.breakTime3!,
            attendance.value.breakTime4 == null
                ? ''
                : attendance.value.breakTime4!,
            breakTimeWithEnd,
            attendance.value.breakTime6 == null
                ? ''
                : attendance.value.breakTime6!,
            attendance.value.checkinTime!,
            attendance.value.checkoutTime!,
            attendance.value.reason!,
            currentStatus);
        breakTime5(true);

        breakButton.value == true ? breakButton(false) : breakButton(true);
        clickLoading(false);
        break;
      case 6:
        clickLoading(true);
        await getLocationForBreak();
        await getBreak(
            attendance.value.projectId!,
            attendance.value.date!,
            long,
            lat,
            distance,
            address,
            difference,
            attendance.value.breakTime == null
                ? ''
                : attendance.value.breakTime!,
            attendance.value.lunchTime == null
                ? ''
                : attendance.value.lunchTime!,
            attendance.value.breakTime3 == null
                ? ''
                : attendance.value.breakTime3!,
            attendance.value.breakTime4 == null
                ? ''
                : attendance.value.breakTime4!,
            attendance.value.breakTime5 == null
                ? ''
                : attendance.value.breakTime5!,
            breakTimeWithEnd,
            attendance.value.checkinTime!,
            attendance.value.checkoutTime!,
            attendance.value.reason!,
            currentStatus);
        breakTime6(true);

        breakButton.value == true ? breakButton(false) : breakButton(true);
        clickLoading(false);
        break;
    }
  }

  Future<void> getBreak(
    String projectIdForUpdate,
    String dateForUpdate,
    String long,
    String lat,
    String distance,
    String address,
    String difference,
    String breakForUpdate,
    String lunchFotUpdate,
    String break3ForUpdate,
    String break4ForUpdate,
    String break5ForUpdate,
    String break6ForUpdate,
    String checkinTimeForUpdate,
    String checkoutTimeForUpdate,
    String reasonForUpdate,
    String currentStatus,
  ) async {
    Attendance attendance1 = Attendance(
        projectId: projectIdForUpdate,
        date: dateForUpdate,
        point_1: long,
        point_2: lat,
        distance: distance,
        address: address,
        difference: difference,
        breakTime: breakForUpdate,
        lunchTime: lunchFotUpdate,
        breakTime3: break3ForUpdate,
        breakTime4: break4ForUpdate,
        breakTime5: break5ForUpdate,
        breakTime6: break6ForUpdate,
        checkinTime: checkinTimeForUpdate,
        checkoutTime: checkoutTimeForUpdate,
        reason: reasonForUpdate,
        total_hours: '',
        photo: '',
        current_status: currentStatus);
    attendance.value =
        await ApiService.attendance(attendance.value.id!, attendance1);
  }

  getLocationForBreak() async {
    await checkGpsForEnter();
    position = await Geolocator.getCurrentPosition(
        desiredAccuracy: LocationAccuracy.high);
    long = position.longitude.toString();
    lat = position.latitude.toString();
    double distanceInMeters = Geolocator.distanceBetween(
        double.parse(projectLang),
        double.parse(projectLate),
        position.latitude,
        position.longitude);
    final roundDistace = (distanceInMeters.round());
    distance = roundDistace.toStringAsFixed(0);
    difference =
        (int.parse(distance) - int.parse(projectAllowedDistance)).toString();
    final coordinates =
        await placemarkFromCoordinates(position.latitude, position.longitude);
    Placemark placemark = coordinates[0];
    String place =
        ' ${coordinates[0].street}, ${coordinates[0].thoroughfare}, ${coordinates[0].locality}.';
    address = place.toString();
  }

  Future checkoutDialog() {
    return Get.defaultDialog(
      contentPadding: const EdgeInsets.all(20),
      radius: 5,
      title: 'Reason',
      titleStyle: const TextStyle(color: Colors.redAccent),
      content: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          const Text('Today Work Status ?'),
          const SizedBox(height: 10.0),
          TextField(
            controller: workStatus,
            decoration: const InputDecoration(
              border: OutlineInputBorder(
                borderSide: BorderSide(color: Colors.grey),
              ),
              hintText: 'Enter Status',
            ),
          ),
          const SizedBox(height: 10.0),
          ElevatedButton(
              style: const ButtonStyle(
                  shape: MaterialStatePropertyAll(RoundedRectangleBorder(
                      borderRadius: BorderRadius.all(Radius.circular(5.0)))),
                  backgroundColor: MaterialStatePropertyAll(darkBlue)),
              onPressed: () {
                Get.back();
                checkOutFunction();
              },
              child: const Text('Check Out', style: TextStyle(color: white))),
        ],
      ),
    );
  }

  Future<void> checkOutFunction() async {
    clickLoading(true);
    await serverTime();
    await getLocationForBreak();
    DateFormat format = DateFormat('hh:mm a');
    DateTime start = format.parse(time);
    DateTime end = format.parse(attendance.value.checkinTime!);
    String startTime =
        start.toLocal().toIso8601String().split('T')[1].substring(0, 8);
    String endTime =
        end.toLocal().toIso8601String().split('T')[1].substring(0, 8);
    Duration totalHours = DateTime.parse('$date $startTime')
        .difference(DateTime.parse('$date $endTime'));
    String totalHourss = '${totalHours.inHours}h ${totalHours.inMinutes % 60}m';
    Attendance attendance1 = Attendance(
        projectId: attendance.value.projectId,
        date: attendance.value.date,
        point_1: long,
        point_2: lat,
        distance: distance,
        address: address,
        difference: difference,
        breakTime: attendance.value.breakTime ?? '',
        lunchTime: attendance.value.lunchTime ?? '',
        breakTime3: attendance.value.breakTime3 ?? '',
        breakTime4: attendance.value.breakTime4 ?? '',
        breakTime5: attendance.value.breakTime5 ?? '',
        breakTime6: attendance.value.breakTime6 ?? '',
        checkinTime: attendance.value.checkinTime,
        checkoutTime: time,
        reason: '${attendance.value.reason} ,${workStatus.text}',
        total_hours: totalHourss,
        photo: '',
        current_status: 'checkout');

    await ApiService.attendance(attendance.value.id!, attendance1);
    attendance.value = await ApiService.getCheckinData();
    completeBreak(true);
    completeLunch(true);
    checkOut(false);
    add(false);
    clickLoading(false);
  }

  void addLayout() async {
    addedLayouts.add(_buildNewLayout(MultipleCheckin(
        checkinTime: '',
        checkoutTime: '',
        randomId: '',
        currentStatus: '',
        checkinAddress: '')));
  }

  Widget _buildNewLayout(MultipleCheckin multipleCheckin) {
    bool checkinBtn = true;
    bool checkoutTime = true;
    checkoutBtn(false);

    String address = '';
    String checkin = '';
    String checout = '';
    multipleCheckin.checkinTime.isNotEmpty
        ? extraCheckinTime = multipleCheckin.checkinTime
        : '';
    multipleCheckin.randomId.isNotEmpty
        ? extraRandomId = multipleCheckin.randomId
        : '';
    if (multipleCheckin.checkoutTime.isEmpty) {
      checkinBtn = false;
      checkoutTime = false;
    }
    if (multipleCheckin.checkinAddress.isNotEmpty) {
      address = multipleCheckin.checkinAddress;
      extraCheckinAddress = multipleCheckin.checkinAddress;
    } else {
      address = 'Please Checkin Your Location';
    }
    if (multipleCheckin.currentStatus == 'Multiple_Checkin') {
      checkoutBtn(true);
      checkoutTime = false;
      add(false);
    }

    return Card(
      elevation: 0.2,
      shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.all(Radius.zero)),
      color: white,
      surfaceTintColor: white,
      child: SizedBox(
        width: double.infinity,
        child: Padding(
          padding: const EdgeInsets.all(10.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'Location',
                style: TextStyle(fontWeight: FontWeight.w600),
              ),
              const SizedBox(
                height: 10.0,
              ),
              Text(
                address,
                style: const TextStyle(fontWeight: FontWeight.w600),
              ),
              const SizedBox(
                height: 10.0,
              ),
              Visibility(
                visible: checkinBtn,
                replacement: checkinBtnWidget(),
                child: RichText(
                  text: TextSpan(children: [
                    const TextSpan(
                        text: 'Check In Time: ',
                        style: TextStyle(color: Colors.black)),
                    TextSpan(
                        text: multipleCheckin!.checkinTime,
                        style: const TextStyle(color: Colors.blue))
                  ], style: const TextStyle(fontWeight: FontWeight.w600)),
                ),
              ),
              const SizedBox(
                height: 10.0,
              ),
              Visibility(
                visible: checkoutTime,
                child: RichText(
                  text: TextSpan(children: [
                    const TextSpan(
                        text: 'Check Out Time: ',
                        style: TextStyle(color: Colors.black)),
                    TextSpan(
                        text: multipleCheckin.checkoutTime,
                        style: const TextStyle(color: Colors.blue))
                  ], style: const TextStyle(fontWeight: FontWeight.w600)),
                ),
              ),
              Visibility(
                  visible: checkoutBtn.value, child: checkoutBtnWidget()),
            ],
          ),
        ),
      ),
    );
  }

  Widget checkinBtnWidget() {
    return Center(
      child: ElevatedButton(
          style: const ButtonStyle(
              shape: MaterialStatePropertyAll(RoundedRectangleBorder(
                  borderRadius: BorderRadius.all(Radius.circular(5.0)))),
              backgroundColor: MaterialStatePropertyAll(darkBlue)),
          onPressed: () async {
            await openCamera(false);
          },
          child: const Text('Check In', style: TextStyle(color: white))),
    );
  }

  Widget checkoutBtnWidget() {
    return Center(
      child: ElevatedButton(
          onPressed: () async {
            clickLoading(true);
            await serverTime();
            await getLocationForBreak();
            DateFormat format = DateFormat('hh:mm a');
            DateTime start = format.parse(time);
            DateTime end = format.parse(extraCheckinTime);
            String startTime =
                start.toLocal().toIso8601String().split('T')[1].substring(0, 8);
            String endTime =
                end.toLocal().toIso8601String().split('T')[1].substring(0, 8);
            Duration totalHours = DateTime.parse('$date $startTime')
                .difference(DateTime.parse('$date $endTime'));
            String totalHourss =
                '${totalHours.inHours}h ${totalHours.inMinutes % 60}m';
            Attendance attendance11 = Attendance(
                date: date,
                point_1: long,
                point_2: lat,
                distance: distance,
                address: address,
                difference: difference,
                extra_checkin: extraCheckinTime,
                extra_checkout: time,
                extra_current_status: 'Multiple_Checkout',
                reason: '',
                extra_photo: 'iamge.jpeg',
                random_id: extraRandomId,
                extra_total_hours: totalHourss,
                projectId: attendance.value.projectId,
                extra_checkout_address: address,
                extra_checkin_address: extraCheckinAddress);
            await ApiService.attendanceForMultilpleCheckin(
                attendance.value.id!, attendance11);
            await ApiService.getMultipleLocation().then((value) => {
                  if (value != null)
                    {
                      addedLayouts.clear(),
                      for (int i = 0; i < value.multipleCheckin!.length; i++)
                        {
                          addedLayouts
                              .add(_buildNewLayout(value.multipleCheckin![i])),
                        }
                    }
                });
            add(true);
            clickLoading(false);
          },
          style: const ButtonStyle(
              shape: MaterialStatePropertyAll(RoundedRectangleBorder(
                  borderRadius: BorderRadius.all(Radius.circular(5.0)))),
              backgroundColor: MaterialStatePropertyAll(darkBlue)),
          child: const Text('Check Out', style: TextStyle(color: white))),
    );
  }

  Future<void> checkinBtnFunctionExtra() async {
    await serverTime();
    await getLocationForBreak();
    Uint8List? bytes = await compressFile(photoFile);
    photoBase64 = base64.encode(bytes!);
    random = await generateThreeDigitRandomNumber();
    Attendance attendance11 = Attendance(
        date: date,
        point_1: long,
        point_2: lat,
        distance: distance,
        address: address,
        difference: difference,
        extra_checkin: time,
        extra_checkout: '8.00 PM',
        extra_current_status: 'Multiple_Checkin',
        reason: '',
        extra_photo: photoBase64,
        random_id: random.toString(),
        extra_total_hours: '',
        projectId: attendance.value.projectId,
        extra_checkout_address: '',
        extra_checkin_address: address);
    await ApiService.attendanceForMultilpleCheckin(
        attendance.value.id!, attendance11);
    await ApiService.getMultipleLocation().then((value) => {
          if (value != null)
            {
              addedLayouts.clear(),
              for (int i = 0; i < value.multipleCheckin!.length; i++)
                {
                  addedLayouts.add(_buildNewLayout(value.multipleCheckin![i])),
                }
            }
        });
  }

  Future<void> multipleCheck() async {
    await ApiService.getMultipleLocation().then((value) => {
          if (value != null)
            {
              addedLayouts.clear(),
              for (int i = 0; i < value.multipleCheckin!.length; i++)
                {
                  addedLayouts.add(_buildNewLayout(value.multipleCheckin![i])),
                }
            }
        });
  }
}
