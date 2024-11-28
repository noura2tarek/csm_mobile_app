import 'package:csm_app/data/data_source/remote/dio_helper.dart';
import 'package:get/get.dart';
import '../../data/data_source/local/cache_helper.dart';
import '../../data/data_source/local/secure_storage.dart';
import '../../data/data_source/static/values/values.dart';

class MyServices extends GetxService {
  int? currentIndex = 0;
  String? userId = '';
  // put here any function need to be done in the beginning

  Future<MyServices> init() async {
    //-- Start services --//
    await CacheHelper.init();
    await SecureStorage.init();
    await DioHelper.init();
    currentIndex = CacheHelper.getData(key: 'currentIndex') as int?;
    userId = await SecureStorage.read(key: 'userId');
    pUserId = userId ?? '';
    rememberMeValue = await SecureStorage.read(key: "rememberMe");
    userEmail = await SecureStorage.read(key: "userEmail");
    userPassword = await SecureStorage.read(key: "userPassword");
    //-- End services --//
    return this;
  }
}

//public method
Future initialServices() async {
  await Get.putAsync(() => MyServices().init());
}
