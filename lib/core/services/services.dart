import 'package:csm_app/data/data_source/local/cache_helper.dart';
import 'package:csm_app/data/data_source/remote/dio_helper.dart';
import 'package:get/get.dart';
import '../values/values.dart';

class MyServices extends GetxService {

  int? currentIndex = 0;
  String? userId = '';
  // put here any function need to be done in the beginning

  Future<MyServices> init() async {
    // Start services
    await CacheHelper.init();
    await DioHelper.init();
    currentIndex = CacheHelper.getData(key: 'currentIndex') as int?;
    userId = CacheHelper.getData(key: 'userId') as String?;
    pUserId = userId ?? '';
    // End services

    return this;
  }
}

//public method
Future initialServices() async {
  await Get.putAsync(() => MyServices().init());
}
