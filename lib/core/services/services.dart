import 'package:get/get.dart';
import 'package:shared_preferences/shared_preferences.dart';

class MyServices extends GetxService {
  late SharedPreferences sharedPreferences;

  // put here any function need to be done in the beginning
  Future<MyServices> init() async {
    sharedPreferences = await SharedPreferences.getInstance();

    return this;
  }
}

//public method
Future initialServices() async {
  await Get.putAsync(() => MyServices().init());
}
