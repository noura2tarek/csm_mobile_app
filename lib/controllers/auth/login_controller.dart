import 'package:csm_app/data/data_source/local/cache_helper.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:jwt_decoder/jwt_decoder.dart';
import '../../core/utils/app_routes.dart';
import '../../core/values/values.dart';

abstract class LoginController extends GetxController {
  login({
    required String email, //user name
    required String password,
  });

  goToForgetPassword();

  changePassword1Visibility();

  rememberMeMethod(bool? value);
}

class LoginControllerImp extends LoginController {
  late TextEditingController emailController;
  late TextEditingController passwordController;
  IconData suffixIcon = Icons.visibility_outlined;
  bool obsecure = true;
  bool check = true;

  @override
  void onInit() {
    emailController = TextEditingController();
    passwordController = TextEditingController();
    super.onInit();
  }

  // login function
  //http://localhost:5000/doc/#/default/post_api_v1_auth_login
  @override
  login({
    required String email, //user name
    required String password,
    //  String lang = 'en',
  }) {
    //method to post login data to api by using dio
    //192.168.1.6
    //emit(ShopLoginLoadingState());
    // DioHelper.postData(
    //   url: "http://192.168.1.6:5000/api/v1/auth/login",
    //   data: {
    //     "email": email,
    //     "password": password,
    //   },
    // ).then((value) {
    //   var response = json.decode(value.data);
    //    print(response);
    //      // var loginModel = LoginModel.fromJson(response);
    //  // print(loginModel);
    //   //dynamic decodedToken = JwtDecoder.decode(loginModel.data!.token!);
    //  // print(decodedToken);
    //   // _Map<String, dynamic>' is not a subtype of type 'String'
    //
    //
    // }).catchError((error) {
    //   print(error.toString());
    //   //emit(ShopLoginErrorState(error.toString()));
    // });

    // after login success , save key to shared pref
   String token = "eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpZCI6ImI3MTk3ZDhmLWVhNDQtNGQwYy05ZDRhLWM5Y2U2OWZhYTg2YSIsImVtYWlsIjoiYWhtZWRAYWl0YmVnLmNvbSIsInVzZXJUeXBlIjoiYWdlbnQiLCJmaXJzdE5hbWUiOiJBaG1lZCIsIkxhc3ROYW1lIjoiQWxpIiwic3VwcG9ydFVzZXIiOjEsImltYWdlIjpudWxsLCJpYXQiOjE3MjExNjcwOTMsImV4cCI6MTcyODk0MzA5M30.lgSN7zmYJkTqztC5aJT-R6k_sbvXoY_1WDj5myemlNI";
    CacheHelper.savaData(key: "token", value: token);
    Map<String, dynamic> decodedToken = JwtDecoder.decode(token);
    if(decodedToken["userType"] == "customer") {
      print(" customer");
      if(decodedToken["isManager"] ==  1){
        isManager = true;
        print("isManager is $isManager");
      } else{
        isManager = false;
        print("isManager is $isManager");
      }
      Get.offNamed(AppRoutes.homeLayoutRoute);
    } else {
      print("not customer");
      Get.offNamed(AppRoutes.notAuthorizedRoute);
    }
    // nav to home
    //Get.offNamed(AppRoutes.homeLayoutRoute);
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
  void dispose() {
    emailController.dispose();
    passwordController.dispose();
    super.dispose();
  }
}
