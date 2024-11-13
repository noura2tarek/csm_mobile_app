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
    //print('current index is $currentIndex');
    userId = await SecureStorage.read(key: 'userId');
    //print('user id is $userId');
    pUserId = userId ?? '';
    rememberMeValue = await SecureStorage.read(key: "rememberMe");
    //print('remember value is $rememberMeValue');
    userEmail = await SecureStorage.read(key: "userEmail");
    //print('user email value is $userEmail');
    userPassword = await SecureStorage.read(key: "userPassword");
    //print('user password value is $userPassword');
    //-- End services --//
    return this;
  }
}

//public method
Future initialServices() async {
  await Get.putAsync(() => MyServices().init());
}
