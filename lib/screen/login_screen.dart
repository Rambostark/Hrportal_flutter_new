import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:hr_portal_new_ui_flutter/constants/constant.dart';
import 'package:hr_portal_new_ui_flutter/constants/validation.dart';
import 'package:hr_portal_new_ui_flutter/controller/login_controller.dart';
import 'package:toast/toast.dart';

import '../packages/internet/internet_popup.dart';

class LoginScreen extends StatelessWidget {
  LoginScreen({super.key});
  final LoginController loginController = Get.put(LoginController());

  @override
  Widget build(BuildContext context) {
    InternetPopup().initialize(context: context);
    ToastContext().init(context);
    return Scaffold(
      body: SingleChildScrollView(
        child: Container(
          decoration: const BoxDecoration(
            image: DecorationImage(
                image: AssetImage(AppImage.loginBg),
                alignment: Alignment.topCenter,
                fit: BoxFit.contain),
          ),
          child: Column(
            children: [
              SizedBox(
                height: Get.height * 0.18,
              ),
              const Image(
                image: AssetImage(AppImage.logo),
                width: 200.0,
                height: 200.0,
              ),
              SizedBox(
                height: Get.height * 0.05,
              ),
              Obx(
                () => Form(
                  key: loginController.form,
                  child: Visibility(
                    visible: loginController.forgotPassword.value,
                    replacement: forgotPage(),
                    child: Column(children: [
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 30.0),
                        child: TextFormField(
                          validator: (value) => isValidMobileNumber(value!),
                          autovalidateMode: AutovalidateMode.onUserInteraction,
                          decoration: const InputDecoration(
                            border: OutlineInputBorder(
                                borderSide: BorderSide(color: Colors.grey)),
                            labelText: 'Phone Number',
                            counterText: '',
                            hintStyle: TextStyle(color: Colors.grey),
                          ),
                          controller: loginController.phone,
                          keyboardType: TextInputType.phone,
                          maxLength: 10,
                        ),
                      ),
                      SizedBox(
                        height: Get.height * 0.023,
                      ),
                      Obx(
                        () => Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 30.0),
                          child: TextFormField(
                            decoration: InputDecoration(
                              border: const OutlineInputBorder(
                                  borderSide: BorderSide(color: Colors.grey)),
                              labelText: 'Password',
                              suffixIcon: GestureDetector(
                                child: Icon(
                                    loginController.passwordVisibility.value
                                        ? Icons.visibility_off
                                        : Icons.visibility),
                                onTap: () {
                                  loginController.passwordVisibility.value =
                                      !loginController.passwordVisibility.value;
                                },
                              ),
                              hintStyle: const TextStyle(color: Colors.grey),
                            ),
                            obscureText:
                                loginController.passwordVisibility.value,
                            controller: loginController.password,
                            keyboardType: TextInputType.visiblePassword,
                          ),
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 30.0),
                        child: Align(
                          alignment: Alignment.centerRight,
                          child: TextButton(
                              onPressed: () {
                                loginController.forgotPassword.value = false;
                              },
                              child: const Text(
                                'Forgot Password?',
                                style: TextStyle(color: Colors.blueAccent),
                              )),
                        ),
                      ),
                      SizedBox(
                        height: Get.height * 0.013,
                      ),
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 30.0),
                        child: MaterialButton(
                          onPressed: () async {
                            if (loginController.form.currentState!.validate()) {
                              loginController.login();
                            }
                            // String? id = await _getId();
                            // loginRequest.phone = phone.text;
                            // loginRequest.password = password.text;
                            // loginRequest.device_id = id!;
                            //
                            // final SharedPreferences sharedPreferences =
                            // await SharedPreferences.getInstance();
                            // await apiService
                            //     .fetchData(loginRequest, context)
                            //     .then((value) => {
                            //   if (value?.status == 'success')
                            //     {
                            //       sharedPreferences.setString(
                            //           'token', value!.token),
                            //       sharedPreferences.setString(
                            //           'phone', phone.text),
                            //       sharedPreferences.setString(
                            //           'role', value.role),
                            //       sharedPreferences.setBool(
                            //           'login', true),
                            //       Navigator.pushReplacement(
                            //           context,
                            //           MaterialPageRoute(
                            //               builder: (context) =>
                            //               const MainScreen()))
                            //     }
                            // });
                          },
                          height: 50.0,
                          minWidth: double.infinity,
                          color: Colors.blue[900],
                          child: const Text('LogIn',
                              style: TextStyle(color: Colors.white)),
                        ),
                      )
                    ]),
                  ),
                ),
              )
            ],
          ),
        ),
      ),
    );
  }

  Widget forgotPage() {
    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 30.0),
          child: TextField(
            decoration: const InputDecoration(
              border: OutlineInputBorder(
                  borderSide: BorderSide(color: Colors.grey)),
              labelText: 'Email',
              counterText: '',
              hintStyle: TextStyle(color: Colors.grey),
            ),
            controller: loginController.email,
            keyboardType: TextInputType.emailAddress,
          ),
        ),
        SizedBox(
          height: Get.height * 0.023,
        ),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 30.0),
          child: MaterialButton(
            onPressed: () async {
              // EmailRequest emailRequest = EmailRequest(email: email.text);
              // await apiService.forgotPassword(emailRequest).then((value) =>
              //     ScaffoldMessenger.of(context)
              //         .showSnackBar(SnackBar(content: Text(value.toString()))));
            },
            height: 50.0,
            minWidth: double.infinity,
            color: Colors.blue[900],
            child: const Text('RESET PASSWORD',
                style: TextStyle(color: Colors.white)),
          ),
        ),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 30.0),
          child: Align(
            alignment: Alignment.center,
            child: TextButton(
                onPressed: () {
                  loginController.forgotPassword.value = true;
                },
                child: const Text(
                  'Back to Login',
                  style: TextStyle(color: Colors.blueAccent),
                )),
          ),
        ),
      ],
    );
  }
}
