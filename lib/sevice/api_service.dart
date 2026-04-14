import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:ntp/ntp.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:toast/toast.dart';
import '../constants/colors.dart';
import '../constants/string.dart';
import '../model/attendance_model.dart';
import '../model/get_attendance_model.dart';
import '../model/leave_model.dart';
import '../model/login_model.dart';
import 'package:http/http.dart';

import '../model/payslip.dart';
import '../model/profile_model.dart';
import '../model/tasklist_model.dart';

class ApiService {
  static Future<String> getToken() async {
    SharedPreferences sharedPreferences = await SharedPreferences.getInstance();
    return sharedPreferences.getString('token')!;
  }

  static Future<String> serverTime() async {
    late DateTime myTime;
    myTime = await NTP.now();
    return DateFormat('M,yyyy').format(myTime);
  }

  Future<void> logout(String phone) async {
    await post(Uri.http(trueWavesApi, logoutApi), body: {'phone': phone});
  }

  static Future<LoginResponse?> logIn(LoginRequest loginRequest) async {
    final response = await post(Uri.http(trueWavesApi, loginApi),
        body: loginRequest.toJson());
    if (response.body.contains('success')) {
      return LoginResponse.fromJson(json.decode(response.body));
    } else {
      Map<String, dynamic> responseMap = json.decode(response.body);
      String apiMessage = responseMap['message'];
      Toast.show(
        apiMessage,
        gravity: Toast.bottom,
        textStyle: const TextStyle(color: black, fontSize: 15.0),
        backgroundColor: white,
        duration: 3,
      );

      return null;
    }
  }

  static Future<Profile?> fetchDetail() async {
    String token = await getToken();
    final response = await get(Uri.http(trueWavesApi, taskListApi),
        headers: {'Authorization': 'Bearer $token'});
    if (response.statusCode == 200) {
      return Profile.fromJson(json.decode(response.body)[0]);
    } else if (response.statusCode == 422) {
      return null;
    } else {
      throw Exception('Failed to load');
    }
  }

  static Future<ProfileModel?> getProfile() async {
    String token = await getToken();
    final response = await get(Uri.http(trueWavesApi, profileApi),
        headers: {'Authorization': 'Bearer $token'});
    if (response.statusCode == 200) {
      return ProfileModel.fromJson(json.decode(response.body));
    }
    return null;
  }

  static Future<void> sendLeaveRequest(LeaveRequest leaveRequest) async {
    String token = await getToken();
    final response = await post(Uri.http(trueWavesApi, leaveRequestApi),
        headers: {'Authorization': 'Bearer $token'},
        body: leaveRequest.toJson());

    if (response.statusCode == 200) {
      return Toast.show(
        'Record Added',
        gravity: Toast.bottom,
        textStyle: const TextStyle(color: black, fontSize: 15.0),
        backgroundColor: white,
        duration: 3,
      );
    }
    Map<String, dynamic> responseMap = json.decode(response.body);
    String apiMessage = responseMap['message'];
    return Toast.show(
      apiMessage,
      gravity: Toast.bottom,
      textStyle: const TextStyle(color: black, fontSize: 15.0),
      backgroundColor: white,
      duration: 3,
    );
  }

  static Future<List<LeaveModel>?> leaveList() async {
    String token = await getToken();
    final response = await get(Uri.http(trueWavesApi, leaveRequestApi),
        headers: {'Authorization': 'Bearer $token'});
    if (response.statusCode == 200) {
      final List body = json.decode(response.body);
      return body.map((e) => LeaveModel.fromJson(e)).toList();
    }
    return null;
  }

  static Future<String> getPayslip(String param) async {
    String token = await getToken();
    final queryParam = {'month': param};
    final response = await get(
      Uri.http(trueWavesApi, payslipApi).replace(queryParameters: queryParam),
      headers: {'Authorization': 'Bearer $token'},
    );
    if (response.statusCode == 200) {
      PaySlip paySlip = PaySlip.fromJson(json.decode(response.body));
      Toast.show(
        'Payslip Downloading',
        gravity: Toast.bottom,
        textStyle: const TextStyle(color: black, fontSize: 15.0),
        backgroundColor: white,
        duration: 3,
      );
      return paySlip.pdf;
    } else {
      return '';
    }
  }

  static Future<List<AttendanceList>> attendanceGet(String month) async {
    String token = await getToken();
    final queryParam = {'month': month};
    final response = await get(
        Uri.http(trueWavesApi, attendanceApi)
            .replace(queryParameters: queryParam),
        headers: {'Authorization': 'Bearer $token'});
    if (response.statusCode == 200) {
      final List body = json.decode(response.body);
      return body.map((e) => AttendanceList.fromJson(e)).toList();
    } else {}
    return <AttendanceList>[];
  }

  static Future<Attendance> getCheckinData() async {
    String token = await getToken();
    final response = await get(Uri.http(trueWavesApi, attendanceGetApi),
        headers: {'Authorization': 'Bearer $token'});
    if (response.statusCode == 200) {
      print('raja');
      print(response.body);
      return Attendance.fromJson(json.decode(response.body));
    } else if (response.statusCode == 500) {
      return Attendance(response: 'No');
    }
    return Attendance(response: 'No');
  }

  static Future<Attendance> attendance(int param, Attendance attendance) async {
    String token = await getToken();
    final queryParam = {'attendance_id': '$param'};
    print(attendance.toJson());
    final response = await post(
      Uri.http(trueWavesApi, attendanceA).replace(queryParameters: queryParam),
      headers: {'Authorization': 'Bearer $token'},
      body: attendance.toJson(),
    );
    if (response.statusCode == 200) {
      return Attendance.fromJson(json.decode(response.body));
    } else {
      throw Exception('Response not show');
    }
  }

  static Future<Attendance> attendanceForMultilpleCheckin(
      int param, Attendance attendance) async {
    String token = await getToken();
    final queryParam = {'attendance_id': '$param'};
    final response = await post(
      Uri.http(trueWavesApi, attendanceA).replace(queryParameters: queryParam),
      headers: {'Authorization': 'Bearer $token'},
      body: attendance.toJsonForExtra(),
    );
    if (response.statusCode == 200) {
      return Attendance.fromJson(json.decode(response.body));
    } else {
      throw Exception(response.body);
    }
  }

  static Future<Attendance?> getMultipleLocation() async {
    String token = await getToken();
    final response = await get(Uri.http(trueWavesApi, attendanceGetApi),
        headers: {'Authorization': 'Bearer $token'});
    if (response.statusCode == 200) {
      return Attendance.fromJsonForExtra(json.decode(response.body));
    } else if (response.statusCode == 422) {
      return null;
    } else {
      print(response.statusCode);
      print(response.body);
      throw Exception('Exception in multi checkin');
    }
  }
}
