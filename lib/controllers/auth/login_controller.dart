import 'package:csm_app/controllers/home_layout_controller.dart';
import 'package:csm_app/data/data_source/local/cache_helper.dart';
import 'package:csm_app/data/data_source/remote/api_constants.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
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
  HomeLayoutControllerImp controller = Get.find();

  @override
  void onInit() {
    emailController = TextEditingController();
    passwordController = TextEditingController();
    super.onInit();
  }

  // login function
  //http:/localhost:5000/doc/#/default/post_api_v1_auth_login
  @override
  login({
    required String email, //user name
    required String password,
  }) async {
    //method to post login data to api by using dio
    //192.168.1.6

    //127.0.0.1
    ///////////-- interceptor -----////////
    // void fetchRequestInformation() async {
    //   // Create a client with the logging interceptor
    //   final client = HttpClientWithInterceptor.build(interceptors: [
    //     LoggingInterceptor(),
    //   ]);
    //
    //   // Use the client to make a request
    //   final response = await client.get(Uri.parse('http://10.0.2.2:5000/api/v1/auth/login'));
    //
    //   // Handle the response
    //   if (response.statusCode == 200) {
    //     print('Request was successful');
    //   } else {
    //     throw Exception('Failed to login');
    //   }
    // }

    DioHelper.postData(
      url: ApiConstants.loginPath,
      data: {
        "email": email,
        "password": password,
      },
    ).then((value) {
      print(value.data);
      //var response = json.decode(value.data);
      //print(response);
      var loginModel = LoginModel.fromJson(value.data);
      print(loginModel);
      token = loginModel.data!.token;
      Get.offNamed(AppRoutes.homeLayoutRoute);

      //dynamic decodedToken = JwtDecoder.decode(loginModel.data!.token!);
      // print(decodedToken);
      // _Map<String, dynamic>' is not a subtype of type 'String'
    }).catchError((error) {
      print(error.toString());
    });

  //   //after login success , save key to shared pref
  //   String token =
  //       "eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpZCI6ImM3YWJkMmYwLWVjYWEtNGVlZC04N2MxLWZmNmU3MmZkNzJmZCIsImVtYWlsIjoibWF6b0B2b2RhZm9uZS5jb20iLCJ1c2VyVHlwZSI6ImN1c3RvbWVyIiwiZmlyc3ROYW1lIjoiTWF6byIsIkxhc3ROYW1lIjoiSWJyYWhpbSIsInN1cHBvcnRVc2VyIjowLCJpbWFnZSI6bnVsbCwiaWF0IjoxNzIxNzQ5MzQ4LCJleHAiOjE3Mjk1MjUzNDh9.7bAQyXfQiF6bphsP0Aeg0rTEgG8DcIkohl05A8TG8XQ";
  //   loginToken = token;
  //   await CacheHelper.savaData(key: "token", value: token);
  //   Map<String, dynamic> decodedToken = JwtDecoder.decode(token);
  //   if (decodedToken["userType"] == "customer") {
  //     print("customer");
  //     if (decodedToken["isManager"] == 1) {
  //       isManager = true;
  //       print("isManager is $isManager");
  //     } else {
  //       isManager = true; // change it to false
  //       print("isManager is $isManager");
  //     }
  //     Get.offNamed(AppRoutes.homeLayoutRoute);
  //   } else {
  //     print("not customer");
  //     Get.offNamed(AppRoutes.notAuthorizedRoute);
  //   }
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
      CacheHelper.removeData(key: "currentIndex")
          .then((value) {
            controller.currentIndex = 0;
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

//  agent token :  "eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpZCI6ImI3MTk3ZDhmLWVhNDQtNGQwYy05ZDRhLWM5Y2U2OWZhYTg2YSIsImVtYWlsIjoiYWhtZWRAYWl0YmVnLmNvbSIsInVzZXJUeXBlIjoiYWdlbnQiLCJmaXJzdE5hbWUiOiJBaG1lZCIsIkxhc3ROYW1lIjoiQWxpIiwic3VwcG9ydFVzZXIiOjEsImltYWdlIjpudWxsLCJpYXQiOjE3MjExNjcwOTMsImV4cCI6MTcyODk0MzA5M30.lgSN7zmYJkTqztC5aJT-R6k_sbvXoY_1WDj5myemlNI";
// customer token:  "eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpZCI6ImM3YWJkMmYwLWVjYWEtNGVlZC04N2MxLWZmNmU3MmZkNzJmZCIsImVtYWlsIjoibWF6b0B2b2RhZm9uZS5jb20iLCJ1c2VyVHlwZSI6ImN1c3RvbWVyIiwiZmlyc3ROYW1lIjoiTWF6byIsIkxhc3ROYW1lIjoiSWJyYWhpbSIsInN1cHBvcnRVc2VyIjowLCJpbWFnZSI6bnVsbCwiaWF0IjoxNzIxNzQ5MzQ4LCJleHAiOjE3Mjk1MjUzNDh9.7bAQyXfQiF6bphsP0Aeg0rTEgG8DcIkohl05A8TG8XQ"
