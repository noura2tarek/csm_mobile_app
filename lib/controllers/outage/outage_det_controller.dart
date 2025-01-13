import 'package:csm_app/data/data_source/remote/api_constants.dart';
import 'package:get/get.dart';
import '../../core/localization/locale_controller.dart';
import '../../data/data_source/remote/dio_helper.dart';
import '../../data/data_source/static/values/values.dart';
import '../../data/models/announcement_out_details_model.dart';
import '../../data/models/announcement_out_model.dart';
import '../../data/models/attachment_model.dart';

abstract class OutageDetailsController extends GetxController {
  //get Outage details
  getOutageDetails();

  // On Refresh
  Future<void> onRefresh();
}

class OutageDetailsControllerImp extends OutageDetailsController {
  late String guiId;
  late LocaleController localeController;

  @override
  void onInit() {
    guiId = Get.arguments['guiId'];
    localeController = Get.find<LocaleController>();
    super.onInit();
  }
  @override
  void onReady() {
    getOutageDetails();
    super.onReady();
  }

  // -- Get Outage Details method --//
  AnnouncementAndOutDetailsModel? outageDetailsModel;
  AnnouncementAndOutData? outageDetailsData;

  bool isLoading = false;

  @override
  getOutageDetails() {
    isLoading = true;
    update();
    DioHelper.getData(
      url: ApiConstants.getOutageDetailsPath(guiId: guiId),
      token: pToken,
      lang: (localeController.languageValue == 'English') ? 'en' : 'ar',
    ).then((value) {
      outageDetailsModel = AnnouncementAndOutDetailsModel.fromJson(value.data);
      outageDetailsData = outageDetailsModel?.data!;
      getOutageAttachments();
      //update();
    }).catchError((error) {
      isLoading = false;
      update();
    });
  }

  AttachmentModel? attachmentModel;
  List<AttachmentData>? attachmentList;

  getOutageAttachments() {
    DioHelper.getData(
      url: ApiConstants.getOutageAttachmentsPath(guiId: guiId),
      token: pToken,
      lang: (localeController.languageValue == 'English') ? 'en' : 'ar',
    ).then((value) {
      isLoading = false;
      attachmentModel = AttachmentModel.fromJson(value.data);
      attachmentList = attachmentModel?.data!;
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
    getOutageDetails();
  }

  @override
  void onClose() {
    outageDetailsModel = null;
    super.onClose();
  }
}
