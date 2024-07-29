import 'package:csm_app/data/data_source/local/cache_helper.dart';
import 'package:csm_app/data/data_source/remote/api_constants.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:jwt_decoder/jwt_decoder.dart';
import '../../core/utils/app_routes.dart';
import '../../core/values/values.dart';
import '../../data/data_source/remote/dio_helper.dart';
import '../../data/models/login_model.dart';

abstract class LoginController extends GetxController {
  login({
    required String email,
    required String password,
  });

  changePassword1Visibility();

  rememberMeMethod(bool? value);

  goToForgetPassword();

  logOut();
}

class LoginControllerImp extends LoginController {
  late TextEditingController emailController;
  late TextEditingController passwordController;
  IconData suffixIcon = Icons.visibility_outlined;
  bool obsecure = true;
  bool check = false;
  String? loginToken;
  late LoginModel loginModel;

  @override
  void onInit() {
    emailController = TextEditingController();
    passwordController = TextEditingController();
    super.onInit();
  }

  // login function
  @override
  login({
    required String email,
    required String password,
  }) {
    //method to post login data to api by using dio
    //127.0.0.1
    DioHelper.postData(
      url: ApiConstants.loginPath,
      data: {
        "email": email,
        "password": password,
      },
    ).then((value) {
      //var response = json.decode(value.data);
      //print(response);
      if (value.statusCode == 200) {
        // successful API Call
        loginModel = LoginModel.fromJson(value.data);
        pToken = loginModel.data!.token;
        loginToken = loginModel.data!.token;
        print("token is $pToken");
        // After login success , save key to shared pref
        Map<String, dynamic> decodedToken = JwtDecoder.decode(pToken);
        if (decodedToken["userType"] == "customer") {
          print("customer");
          CacheHelper.savaData(key: "token", value: loginModel.data!.token)
              .then((value) {
            Get.offNamed(AppRoutes.homeLayoutRoute);
          });
        } else {
          print("not customer");
          Get.offNamed(AppRoutes.notAuthorizedRoute);
        }
        update();
      } else {
        print("login failed with status code ${value.statusCode}");
      }
      // _Map<String, dynamic>' is not a subtype of type 'String'
    }).catchError((error) {
      print(error.toString());
    });

    //   String token =
    //       "eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpZCI6ImM3YWJkMmYwLWVjYWEtNGVlZC04N2MxLWZmNmU3MmZkNzJmZCIsImVtYWlsIjoibWF6b0B2b2RhZm9uZS5jb20iLCJ1c2VyVHlwZSI6ImN1c3RvbWVyIiwiZmlyc3ROYW1lIjoiTWF6byIsIkxhc3ROYW1lIjoiSWJyYWhpbSIsInN1cHBvcnRVc2VyIjowLCJpbWFnZSI6bnVsbCwiaWF0IjoxNzIxNzQ5MzQ4LCJleHAiOjE3Mjk1MjUzNDh9.7bAQyXfQiF6bphsP0Aeg0rTEgG8DcIkohl05A8TG8XQ";
  }

  @override
  changePassword1Visibility() {
    obsecure = !obsecure;
    suffixIcon =
        obsecure ? Icons.visibility_outlined : Icons.visibility_off_outlined;
    update();
  }

  @override
  goToForgetPassword() {
    Get.toNamed(AppRoutes.forgotPasswordRoute); // off named
  }

  @override
  rememberMeMethod(bool? value) {
    if (value != null) check = value;
    update();
  }

  @override
  logOut() {
    print("Start log out");
    CacheHelper.removeData(key: "token").then((value) {
      CacheHelper.removeData(key: "currentIndex").then((value) {
        currentIndex = 0;
        update();
        Get.offAllNamed(AppRoutes.loginRoute);
      });
    }).catchError((error) {
      print(error.toString());
    });
  }

  @override
  void dispose() {
    emailController.dispose();
    passwordController.dispose();
    super.dispose();
  }
}

//  agent (ahmed )token : "eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpZCI6IjlhZDZhMmMwLTI2ZGYtNDMxZC04NjRiLWYzNzk1NzM3MDcxYyIsImVtYWlsIjoiYWhtZWRAYWl0YmVnLmNvbSIsInVzZXJUeXBlIjoiYWdlbnQiLCJmaXJzdE5hbWUiOiJBaG1lZCIsIkxhc3ROYW1lIjoiQWxpIiwic3VwcG9ydFVzZXIiOjEsImltYWdlIjpudWxsLCJpYXQiOjE3MjIyNTM0MzcsImV4cCI6MTczMDAyOTQzN30.LfNDNjgwWX1mBME9EaX72R7njjuTe8jDzC3q6KP4wwc";
// customer token:  "eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpZCI6ImM3YWJkMmYwLWVjYWEtNGVlZC04N2MxLWZmNmU3MmZkNzJmZCIsImVtYWlsIjoibWF6b0B2b2RhZm9uZS5jb20iLCJ1c2VyVHlwZSI6ImN1c3RvbWVyIiwiZmlyc3ROYW1lIjoiTWF6byIsIkxhc3ROYW1lIjoiSWJyYWhpbSIsInN1cHBvcnRVc2VyIjowLCJpbWFnZSI6bnVsbCwiaWF0IjoxNzIxNzQ5MzQ4LCJleHAiOjE3Mjk1MjUzNDh9.7bAQyXfQiF6bphsP0Aeg0rTEgG8DcIkohl05A8TG8XQ"
// mazo company id : d1b6e97a-75aa-4b02-b481-955f9c269a43
// ahmed company id: 153b916c-5ace-4026-ad27-9fafb0831552  //AITB
//153b916c-5ace-4026-ad27-9fafb0831552
