import 'package:csm_app/data/data_source/remote/api_constants.dart';
import 'package:get/get.dart';
import '../../core/localization/locale_controller.dart';
import '../../data/data_source/remote/dio_helper.dart';
import '../../data/data_source/static/values/values.dart';
import '../../data/models/announcement_out_details_model.dart';
import '../../data/models/announcement_out_model.dart';
import '../../data/models/attachment_model.dart';

abstract class AnnouncementDetailsController extends GetxController {
  //get announcement details
  getAnnouncementDetails();

  // On Refresh
  Future<void> onRefresh();
}

class AnnouncementDetailsControllerImp extends AnnouncementDetailsController {
  late String guiId;
  late String id;
  late LocaleController localeController;

  @override
  void onInit() {
    guiId = Get.arguments['guiId'];
    id = Get.arguments['announcementId'];
    localeController = Get.find<LocaleController>();
    super.onInit();
  }

  @override
  void onReady() {
    getAnnouncementDetails();
    super.onReady();
  }

  // -- Get Announcement Details method --//
  AnnouncementAndOutDetailsModel? announcementsDetailsModel;
  AnnouncementAndOutData? announcementsDetailsData;

  bool isLoading = false;

  @override
  getAnnouncementDetails() {
    isLoading = true;
    update();
    DioHelper.getData(
      url: ApiConstants.getAnnouncementDetailsPath(guiId: guiId),
      token: pToken,
      lang: (localeController.languageValue == 'English') ? 'en' : 'ar',
    ).then((value) {
      announcementsDetailsModel =
          AnnouncementAndOutDetailsModel.fromJson(value.data);
      announcementsDetailsData = announcementsDetailsModel?.data!;
      getAnnouncementAttachments();
      //update();
    }).catchError((error) {
      isLoading = false;
      update();
    });
  }

  AttachmentModel? attachmentModel;
  List<AttachmentData> attachmentList = [];

  getAnnouncementAttachments() {
    DioHelper.getData(
      url: ApiConstants.getAnnouncementAttachmentsPath(guiId: guiId),
      token: pToken,
      lang: (localeController.languageValue == 'English') ? 'en' : 'ar',
    ).then((value) {
      isLoading = false;
      attachmentModel = AttachmentModel.fromJson(value.data);
      attachmentList = attachmentModel?.data ?? [];
      update();
    }).catchError((error) {
      isLoading = false;
      update();
    });
  }

  //-- On Refresh --//
  @override
  Future<void> onRefresh() async {
    await Future.delayed(const Duration(milliseconds: 1000));
    getAnnouncementDetails();
  }

  @override
  void onClose() {
    announcementsDetailsModel = null;
    super.onClose();
  }
}
