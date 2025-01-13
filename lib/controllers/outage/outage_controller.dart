import 'dart:async';
import 'package:csm_app/core/localization/locale_controller.dart';
import 'package:csm_app/data/data_source/remote/api_constants.dart';
import 'package:get/get.dart';
import 'package:pull_to_refresh/pull_to_refresh.dart';
import '../../core/utils/app_routes.dart';
import '../../data/data_source/remote/dio_helper.dart';
import '../../data/data_source/static/values/values.dart';
import '../../data/models/announcement_out_model.dart';

abstract class OutagesController extends GetxController {
  // Get Outages
  getOutages();

  // Go to Outage details method
  goToOutageDetails({required String id, required String guiId});

  // On refresh
  Future<void> onRefresh();

  Future<void> onLoading();
}

class OutagesControllerImp extends OutagesController {
  late LocaleController localeController;
  RefreshController refreshController =
      RefreshController(initialRefresh: false);

  @override
  void onInit() {
    localeController = Get.find<LocaleController>();
    super.onInit();
  }
  @override
  void onReady() {
    getOutages();
    super.onReady();
  }

  bool outageLoading = false;

  //--- Get Outages method ---//
  late AnnouncementAndOutModel outagesModel;

  List<AnnouncementAndOutData> outagesList = [];

  @override
  getOutages() async {
    outageLoading = true;
    update();
    DioHelper.getData(
      url: ApiConstants.outagesPath,
      token: pToken,
      lang: (localeController.languageValue == 'English') ? 'en' : 'ar',
    ).then((value) {
      outageLoading = false;
      outagesModel = AnnouncementAndOutModel.fromJson(value.data);
      if (outagesModel.data != null) {
        outagesList = outagesModel.data!;
      }
      update();
    }).catchError((error) {
      outageLoading = false;
      update();
    });
  }

  //--- Go to Outage details method ---//
  @override
  goToOutageDetails({required String id, required String guiId}) {
    // nav to outage details
    Get.toNamed(AppRoutes.outageDetailsRoute, arguments: {
      'outageId': id,
      'guiId': guiId,
    });
  }

  // on refresh
  @override
  Future<void> onRefresh() async {
    await Future.delayed(const Duration(milliseconds: 1000));
    getOutages();
    refreshController.refreshCompleted();
    update();
  }

  // on loading
  @override
  Future<void> onLoading() async {
    await Future.delayed(const Duration(milliseconds: 1000));
    getOutages();
    refreshController.loadComplete();
    update();
  }
}
