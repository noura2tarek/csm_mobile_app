import 'package:csm_app/data/data_source/remote/dio_helper.dart';
import 'package:get/get.dart';
import '../../data/data_source/local/cache_helper.dart';
import '../../data/data_source/local/secure_storage.dart';
import '../../data/data_source/static/values/values.dart';
import '../utils/app_strings_en.dart';
import 'package:timezone/data/latest.dart' as tzData;

class MyServices extends GetxService {
  int? currentIndex = 0;
  String? userId = '';
  // put here any function need to be done in the beginning

  Future<MyServices> init() async {
    //-- Start services --//
    await CacheHelper.init();
    await SecureStorage.init();
    await DioHelper.init();
    tzData.initializeTimeZones();
    currentIndex =
        CacheHelper.getData(key: AppStringsEn.currentIndexKey) as int?;
    userName = (CacheHelper.getData(key: AppStringsEn.userNameKey) as String?) ?? '';
    try {
      userId = await SecureStorage.read(key: AppStringsEn.userIdKey);
      pUserId = userId ?? '';
      rememberMeValue =
          await SecureStorage.read(key: AppStringsEn.rememberMeKey);
      userEmail = await SecureStorage.read(key: AppStringsEn.userEmailKey);
      userPassword =
          await SecureStorage.read(key: AppStringsEn.userPasswordKey);
    } catch (e) {
      await SecureStorage.deleteAllData();
      // print('Error reading secure storage: $e');
    }

    //-- End services --//
    return this;
  }
}

//public method
Future initialServices() async {
  await Get.putAsync(() => MyServices().init());
}
