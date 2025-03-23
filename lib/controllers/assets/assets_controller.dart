import 'package:csm_app/core/localization/locale_controller.dart';
import 'package:csm_app/data/data_source/remote/api_constants.dart';
import 'package:csm_app/data/models/asset_model.dart';
import 'package:get/get.dart';
import '../../core/functions/functions.dart';
import '../../data/data_source/remote/dio_helper.dart';
import '../../data/data_source/static/values/values.dart';

abstract class AssetsController extends GetxController {
  getUserAssets();

// goToAssetDetails({
//   required String guiId,
//   required String ticketType,
//   required String? id,
// });
}

class AssetsControllerImp extends AssetsController {
  late AssetModel assetsModel;
  late LocaleController localeController;
  List<AssetData> assetsList = [];

  @override
  void onInit() {
    localeController = Get.find<LocaleController>();
    super.onInit();
  }

  @override
  void onReady() async {
    bool networkConnection = await checkInternetC();
    if (networkConnection == true) {
      getUserAssets();
    }
    super.onReady();
  }

  bool assetsLoading = false;

  @override
  getUserAssets() {
    assetsLoading = true;
    update();
    DioHelper.getData(
      url: ApiConstants.getUserAssetsPath,
      token: pToken,
      lang: (localeController.languageValue == 'English') ? 'en' : 'ar',
    ).then((value) {
      assetsLoading = false;
      assetsModel = AssetModel.fromJson(value.data);
      assetsList = assetsModel.data!;
      print('assets log ============================');
      update();
    }).catchError((_) {
      assetsLoading = false;
      update();
    });
  }

// @override
// goToAssetDetails(
//     {required String? guiId,
//     required String? ticketType,
//     required String? id}) {
//   // nav to ticket details screen
//   Get.toNamed(AppRoutes.ticketDetailsRoute, arguments: {
//     'guiId': guiId,
//     'id': id,
//     'ticketType': ticketType,
//   });
// }
}
