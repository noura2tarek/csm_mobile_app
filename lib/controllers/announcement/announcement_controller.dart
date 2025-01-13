import 'dart:async';
import 'package:csm_app/core/localization/locale_controller.dart';
import 'package:csm_app/data/data_source/remote/api_constants.dart';
import 'package:csm_app/data/models/announcement_out_model.dart';
import 'package:get/get.dart';
import 'package:pull_to_refresh/pull_to_refresh.dart';
import '../../core/utils/app_routes.dart';
import '../../data/data_source/remote/dio_helper.dart';
import '../../data/data_source/static/values/values.dart';

abstract class AnnouncementsController extends GetxController {
  // Get Announcements
  getAnnouncements();

  // Go to Announcement details method
  goToAnnouncementDetails({required String id, required String guiId});

  // On refresh
  Future<void> onRefresh();

  Future<void> onLoading();
}

class AnnouncementsControllerImp extends AnnouncementsController {
  late LocaleController localeController;
  late RefreshController refreshController;

  @override
  void onInit() {
    refreshController = RefreshController(initialRefresh: false);
    localeController = Get.find<LocaleController>();
    super.onInit();
  }

  @override
  void onReady() async {
    getAnnouncements();
    super.onReady();
  }

  bool announcementsLoading = false;

  //--- Get Announcements method ---//
  late AnnouncementAndOutModel announcementsModel;

  List<AnnouncementAndOutData> announcementsList = [];

  @override
  getAnnouncements() async {
    announcementsLoading = true;
    update();
    await DioHelper.getData(
      url: ApiConstants.announcementsPath,
      token: pToken,
      lang: (localeController.languageValue == 'English') ? 'en' : 'ar',
    ).then((value) {
      announcementsLoading = false;
      announcementsModel = AnnouncementAndOutModel.fromJson(value.data);
      if (announcementsModel.data != null) {
        announcementsList = announcementsModel.data!;
      }
      update();
    }).catchError((error) {
      announcementsLoading = false;
      update();
    });
  }

  //--- Go to announcement details method ---//
  @override
  goToAnnouncementDetails({required String id, required String guiId}) {
    // nav to announcement details
    Get.toNamed(AppRoutes.announcementDetailsRoute, arguments: {
      'announcementId': id,
      'guiId': guiId,
    });
  }

  // on refresh
  @override
  Future<void> onRefresh() async {
    await Future.delayed(const Duration(milliseconds: 1000));
    getAnnouncements();
    refreshController.refreshCompleted();
  }

  // on loading
  @override
  Future<void> onLoading() async {
    await Future.delayed(const Duration(milliseconds: 1000));
    getAnnouncements();
    refreshController.loadComplete();
  }
}
