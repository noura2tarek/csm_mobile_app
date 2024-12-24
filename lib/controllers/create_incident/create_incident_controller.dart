import 'package:csm_app/controllers/open_tickets/open_tickets_controller.dart';
import 'package:csm_app/core/localization/locale_controller.dart';
import 'package:csm_app/core/utils/app_strings_en.dart';
import 'package:csm_app/data/data_source/remote/api_constants.dart';
import 'package:dio/dio.dart' as diop;
import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../core/utils/app_routes.dart';
import '../../core/functions/functions.dart';
import '../../data/data_source/remote/dio_helper.dart';
import '../../data/data_source/static/values/values.dart';
import '../../view/widgets/default_snack_bar.dart';

abstract class CreateIncidentController extends GetxController {
  // on changed drop down
  onChanged({required String? value});

  // Pick file
  addAttachment({required BuildContext context});

  // Remove file
  removeFileAttachment({required int index});

  // Add incident method
  addIncident({required String description});

  postIncident({required diop.FormData formData});
}

class CreateIncidentControllerImp extends CreateIncidentController {
  String sDigitalCategoryId = '';
  String sDigitalCategoryName = '';
  String sDigitalSubCategoryId = '';
  String sDigitalSubCategoryName = '';
  String sDigitalItemId = '';
  String sDigitalItemName = '';
  String urgencyValue = AppStringsEn.low;
  late TextEditingController descriptionController;
  late OpenTicketsControllerImp openTicketsController;
  late LocaleController localeController;

  // picked file variables
  late RxList<PlatformFile> pickedFiles;
  late RxList<String> filesSizes;

  @override
  void onInit() {
    sDigitalCategoryId = Get.arguments['sDigitalCategoryId'];
    sDigitalCategoryName = Get.arguments['sDigitalCategoryName'];
    sDigitalSubCategoryId = Get.arguments['sDigitalSubCategoryId'];
    sDigitalSubCategoryName = Get.arguments['sDigitalSubCategoryName'];
    sDigitalItemId = Get.arguments['sDigitalItemId'];
    sDigitalItemName = Get.arguments['sDigitalItemName'];
    descriptionController = TextEditingController();
    openTicketsController = Get.find<OpenTicketsControllerImp>();
    localeController = Get.find<LocaleController>();
    pickedFiles = <PlatformFile>[].obs;
    filesSizes = <String>[].obs;
    super.onInit();
  }

  // -- Add incident method -- //
  @override
  addIncident({required String description}) async {
    // Create a list of MultipartFile
    List<diop.MultipartFile> fileList = [];
    if (pickedFiles.isNotEmpty) {
      for (var file in pickedFiles) {
        // String fileName = basename(file.path);
        // Get the file name from the file path
        fileList.add(diop.MultipartFile.fromFileSync(
          file.path!,
          filename: file.name,
        ));
      }
    }

    diop.FormData formData = diop.FormData.fromMap({
      "attachment": (fileList.isNotEmpty) ? fileList : null,
      "description": description.isEmpty ? "" : description,
      "urgency": urgencyValue,
      "categoryName": sDigitalCategoryName,
      "digitalSubCategoryId": sDigitalSubCategoryId,
      "issueId": sDigitalItemId,
    });
    postIncident(formData: formData);
  }

  // -- post incident -- //
  @override
  postIncident({required diop.FormData formData}) async {
    // Create a FormData object
    DioHelper.postFormData(
      url: ApiConstants.addIncidentPath,
      data: formData,
      // token from global variables
      token: pToken,
      lang: (localeController.languageValue == 'English') ? 'en' : 'ar',
    ).then((value) {
      // if success
      // show  Snack Bar submitted successfully
      defaultSnackBar(
          message: "${value.data['message']}",
          color: chooseToastColor(ToastStates.SUCCESS));
      // Nav back to home
      Get.offAllNamed(AppRoutes.homeLayoutRoute);
      // then Get open tickets again
      openTicketsController.getOpenTickets();
    }).catchError((error) {});
  }

  // on changed urgency  drop down //
  @override
  onChanged({required String? value}) {
    if (value != null) {
      urgencyValue = value;
    }
    update();
  }

  //-- Add attachment method --//
  @override
  addAttachment({required BuildContext context}) {
    pickFileAttachment(
      context: context,
      pickedFiles: pickedFiles,
      filesSizes: filesSizes,
    );
    update();
  }

  @override
  removeFileAttachment({required int index}) {
    removeFile(
      pickedFiles: pickedFiles,
      filesSizes: filesSizes,
      index: index,
    );
    update();
  }

  // dispose
  @override
  void dispose() {
    descriptionController.dispose();
    super.dispose();
  }

  @override
  void onClose() {
    pickedFiles = <PlatformFile>[].obs;
    filesSizes = <String>[].obs;
    sDigitalItemName = '';
    sDigitalItemId = '';
    sDigitalCategoryName = '';
    sDigitalCategoryId = '';
    sDigitalSubCategoryName = '';
    sDigitalSubCategoryId = '';
    super.onClose();
  }
}
