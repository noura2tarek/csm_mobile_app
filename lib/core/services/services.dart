
import 'package:get/get.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../utils/app_routes.dart';

class MyServices extends GetxService {
  late SharedPreferences sharedPreferences;
  String initialRoute = AppRoutes.loginRoute;

  // put here any function need to be done in the beginning
  Future<MyServices> init() async {
    sharedPreferences = await SharedPreferences.getInstance();
    //String? loginToken = sharedPreferences.getString("token");

    // if (loginToken != null) {
    //   initialRoute = AppRoutes.homeRoute;
    // } else {
    //   initialRoute = AppRoutes.loginRoute;
    // }
    return this;
  }
}

//public method
Future initialServices() async {
  await Get.putAsync(() => MyServices().init());
}
