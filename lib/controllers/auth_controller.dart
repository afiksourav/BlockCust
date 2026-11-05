import 'dart:async';
import 'dart:convert';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:paysecure/data/repositories/auth_repo.dart';
import 'package:paysecure/data/source/errors/check_api_status.dart';
import 'package:paysecure/utils/services/helpers.dart';
import 'package:paysecure/utils/services/localstorage/hive.dart';
import 'package:paysecure/utils/app_constants.dart';
import 'package:get/get.dart';
import 'package:http/http.dart' as http;
import '../routes/routes_name.dart';
import '../utils/services/localstorage/keys.dart';

class AuthController extends GetxController {
  static AuthController get to => Get.find<AuthController>();

  bool isLoading = false;

  // -----------------------sign in--------------------------
  TextEditingController userNameEditingController = TextEditingController();
  TextEditingController signInPassEditingController = TextEditingController();

  String userNameVal = "";
  String singInPassVal = "";
  bool isRemember = false;

  clearSignInController() {
    userNameEditingController.clear();
    signInPassEditingController.clear();
    userNameVal = "";
    singInPassVal = "";
  }

  Future login() async {
    isLoading = true;
    update();
    final loginData = {"username": userNameVal, "password": singInPassVal, "type": 'user'};

    if (kDebugMode) {
      debugPrint('[LOGIN] POST ${AppConstants.baseUrl}${AppConstants.loginUrl}');
      debugPrint(
        '[LOGIN] username=${jsonEncode(userNameVal)} '
        '(length: ${userNameVal.length})',
      );
      debugPrint(
        '[LOGIN] password=<redacted> (length: ${singInPassVal.length}, '
        'leading/trailing whitespace: '
        '${singInPassVal != singInPassVal.trim()})',
      );
      debugPrint('[LOGIN] type=user');
    }

    late final http.Response response;
    try {
      response = await AuthRepo.login(data: loginData);
    } finally {
      isLoading = false;
      update();
    }

    if (kDebugMode) {
      debugPrint('[LOGIN] HTTP status: ${response.statusCode}');
    }

    final data = jsonDecode(response.body);
    if (kDebugMode) {
      if (data is Map) {
        final safeResponse = Map<String, dynamic>.from(data)..removeWhere(
          (key, _) =>
              const {'token', 'access_token', 'refresh_token', 'password'}.contains(key.toString().toLowerCase()),
        );
        debugPrint('[LOGIN] Response: ${jsonEncode(safeResponse)}');
      } else {
        debugPrint('[LOGIN] Response JSON type: ${data.runtimeType}');
      }
    }

    if (response.statusCode == 200) {
      if (data['status'] == 'success') {
        ApiStatus.checkStatus(data['status'], data['message']);
        if (isRemember == true) {
          HiveHelp.write(Keys.userName, userNameVal);
          HiveHelp.write(Keys.userPass, singInPassVal);
        }
        HiveHelp.write(Keys.token, data['token']);
        Get.offAllNamed(RoutesName.bottomNavBar);
        clearSignInController();
      } else {
        ApiStatus.checkStatus(data['status'], data['message']);
      }
    } else {
      Helpers.showSnackBar(msg: '${data['message']}');
    }
  }

  // -----------------------sign up--------------------------
  TextEditingController signupFNameEditingController = TextEditingController();
  TextEditingController signupLNameEditingController = TextEditingController();
  TextEditingController emailEditingController = TextEditingController();
  TextEditingController signUpUserNameEditingController = TextEditingController();
  TextEditingController phoneNumberEditingController = TextEditingController();
  TextEditingController signUpPassEditingController = TextEditingController();
  TextEditingController confirmPassEditingController = TextEditingController();

  String signupFNameVal = "";
  String signupLNameVal = "";
  String signUpUserNameVal = "";
  String emailVal = "";
  String phoneNumberVal = "";
  String signUpPassVal = "";
  String signUpConfirmPassVal = "";
  String countryCode = 'US';
  String phoneCode = '+1';
  String countryName = 'United States';

  clearSignUpController() {
    emailEditingController.clear();
    signUpUserNameEditingController.clear();
    signupFNameEditingController.clear();
    phoneNumberEditingController.clear();
    signUpPassEditingController.clear();
    confirmPassEditingController.clear();
    signupFNameVal = "";
    signUpUserNameVal = "";
    emailVal = "";
    phoneNumberVal = "";
    signUpPassVal = "";
    signUpConfirmPassVal = "";
  }

  Future register() async {
    isLoading = true;
    update();
    http.Response response = await AuthRepo.register(
      data: {
        "firstname": signupFNameVal,
        "lastname": signupLNameVal,
        "username": signUpUserNameVal,
        'email': emailEditingController.text,
        "phone_code": phoneCode,
        "phone": phoneNumberVal,
        "country": countryName,
        "country_code": countryCode,
        "password": signUpPassVal,
        "password_confirmation": signUpConfirmPassVal,
      },
    );
    isLoading = false;
    update();
    var data = jsonDecode(response.body);
    if (response.statusCode == 200) {
      ApiStatus.checkStatus(data['status'], data['message']);
      if (data['status'] == 'success') {
        HiveHelp.write(Keys.token, data['token']);
        Get.offAllNamed(RoutesName.bottomNavBar);
        clearSignUpController();
      }
    } else {
      Helpers.showSnackBar(msg: '${data['message']}');
    }
  }

  //------------------------forgot password----------------------
  TextEditingController forgotPassEmailEditingController = TextEditingController();
  TextEditingController forgotPassNewPassEditingController = TextEditingController();
  TextEditingController forgotPassConfirmPassEditingController = TextEditingController();
  TextEditingController otpEditingController1 = TextEditingController();
  TextEditingController otpEditingController2 = TextEditingController();
  TextEditingController otpEditingController3 = TextEditingController();
  TextEditingController otpEditingController4 = TextEditingController();
  TextEditingController otpEditingController5 = TextEditingController();

  String forgotPassEmailVal = "";
  String forgotPassNewPassVal = "";
  String forgotPassConfirmPassVal = "";
  String otpVal1 = "";
  String otpVal2 = "";
  String otpVal3 = "";
  String otpVal4 = "";
  String otpVal5 = "";

  bool isNewPassShow = true;
  bool isConfirmPassShow = true;

  clearForgotPassNewPassVal() {
    forgotPassNewPassEditingController.clear();
    forgotPassConfirmPassEditingController.clear();
    forgotPassNewPassVal = "";
    forgotPassConfirmPassVal = "";
  }

  clearForgotPassOtpVal() {
    otpEditingController1.clear();
    otpEditingController2.clear();
    otpEditingController3.clear();
    otpEditingController4.clear();
    otpEditingController5.clear();
    otpVal1 = "";
    otpVal2 = "";
    otpVal3 = "";
    otpVal4 = "";
    otpVal5 = "";
  }

  Future forgotPass({bool? isFromOtpPage = false}) async {
    if (isFromOtpPage == false) {
      isLoading = true;
      update();
    }
    http.Response response = await AuthRepo.forgotPass(data: {"email": forgotPassEmailEditingController.text});
    if (isFromOtpPage == false) {
      isLoading = false;
      update();
    }
    var data = jsonDecode(response.body);
    if (response.statusCode == 200) {
      ApiStatus.checkStatus(data['status'], data['message']);
      if (data['status'] == 'success') {
        Get.toNamed(RoutesName.otpScreen);
      }
    } else {
      Helpers.showSnackBar(msg: '${data['message']}');
    }
  }

  //----------------------verify email-----------------
  ///COUNT DOWN TIMER
  int counter = 60;
  late Timer timer;
  bool isStartTimer = false;
  Duration duration = const Duration(seconds: 1);

  void startTimer() {
    timer = Timer.periodic(duration, (timer) {
      if (counter > 0) {
        counter -= 1;
        isStartTimer = true;
        update();
      } else {
        timer.cancel();
        counter = 60;
        isStartTimer = false;
        update();
      }
    });
  }

  Future geCode() async {
    isLoading = true;
    update();
    http.Response response = await AuthRepo.getCode(
      data: {
        "email": forgotPassEmailEditingController.text,
        "code": '${otpVal1 + otpVal2 + otpVal3 + otpVal4 + otpVal5}',
      },
    );
    isLoading = false;
    update();
    var data = jsonDecode(response.body);
    if (response.statusCode == 200) {
      ApiStatus.checkStatus(data['status'], data['message']);
      if (data['status'] == 'success') {
        Get.toNamed(RoutesName.createNewPassScreen);
        clearForgotPassOtpVal();
      }
    } else {
      Helpers.showSnackBar(msg: '${data['message']}');
    }
  }

  Future updatePass() async {
    isLoading = true;
    update();
    http.Response response = await AuthRepo.updatePass(
      data: {
        "password": forgotPassNewPassEditingController.text,
        "password_confirmation": forgotPassConfirmPassEditingController.text,
        "email": forgotPassEmailEditingController.text,
      },
    );
    isLoading = false;
    update();
    var data = jsonDecode(response.body);
    if (response.statusCode == 200) {
      ApiStatus.checkStatus(data['status'], data['message']);
      if (data['status'] == 'success') {
        Get.offAllNamed(RoutesName.loginScreen);
        clearForgotPassNewPassVal();
      }
    } else {
      Helpers.showSnackBar(msg: '${data['message']}');
    }
  }
}
