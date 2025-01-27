import 'dart:io';
import 'package:csm_app/core/localization/locale_controller.dart';
import 'package:csm_app/data/data_source/remote/api_constants.dart';
import 'package:csm_app/view/widgets/dialog/custom_dialog.dart';
import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:dio/dio.dart' as diop;
import '../../core/functions/functions.dart';
import '../../core/utils/app_routes.dart';
import '../../core/utils/app_strings_en.dart';
import '../../data/data_source/remote/dio_helper.dart';
import '../../data/data_source/static/values/values.dart';

abstract class QuickTicketController extends GetxController {
  onChangedUrgency({required String? value});
  onChangedTicketType({required String? value});

  //-- Add quick ticket -- //
  submitQuickTicket({required String description});

  //-- Post quick ticket -- //
  postQuickTicket({required diop.FormData formData});

  //-- Add attachment -- //
  addAttachment({required BuildContext context});

  // -- Remove attachment -- //
  removeFileAttachment({required int index});
}

class QuickTicketControllerImp extends QuickTicketController {
  String urgencyValue = AppStringsEn.low;
  String ticketTypeValue = AppStringsEn.request;
  late TextEditingController descriptionController;
  late LocaleController localeController;

  // picked file variables
  late RxList<PlatformFile> pickedFiles;
  late RxList<String> filesSizes;
  late List<File> filesA;

  @override
  void onInit() {
    descriptionController = TextEditingController();
    super.onInit();
    localeController = Get.find<LocaleController>();
    pickedFiles = <PlatformFile>[].obs;
    filesSizes = <String>[].obs;
    filesA = [];
  }

  // ------ Submit quick ticket ----- //

  @override
  submitQuickTicket({required String description}) {
    // Create a list of MultipartFile
    List<diop.MultipartFile> fileList = [];
    if (pickedFiles.isNotEmpty) {
      for (var file in pickedFiles) {
        fileList.add(diop.MultipartFile.fromFileSync(
          file.path!,
          filename: file.name,
        ));
      }
    }

    diop.FormData formData = diop.FormData.fromMap({
      "attachment": (fileList.isNotEmpty) ? fileList : null,
      "description": description,
      "urgency": urgencyValue,
    });
    postQuickTicket(formData: formData);
  }

  // ------ post Quick ticket request----- //
  @override
  postQuickTicket({required diop.FormData formData}) async {
    // Create a FormData object
    DioHelper.postFormData(
      url: ticketTypeValue == AppStringsEn.request
          ? ApiConstants.quickRequestPath
          : ApiConstants.quickIncidentPath,
      data: formData,
      // token from global variables
      token: pToken,
      lang: (localeController.languageValue == 'English') ? 'en' : 'ar',
    ).then((value) async {
      // Show Dialog when submitted successfully
      await buildCustomDialog(
        context: Get.context!,
        ticketType: ticketTypeValue,
        ticketNumber: ticketTypeValue == AppStringsEn.request
            ? value.data['data']['incidentNumber']
            : value.data['data']['requestNumber'],
      );
      // then nav back to home
      Get.offNamedUntil(AppRoutes.homeLayoutRoute, (route) => false);
    }).catchError((_) {});
  }

  // on changed urgency  drop down
  @override
  onChangedUrgency({required String? value}) {
    if (value != null) {
      urgencyValue = value;
    }
    update();
  }

  // on changed ticket type drop down
  @override
  onChangedTicketType({required String? value}) {
    if (value != null) {
      ticketTypeValue = value;
    }
    update();
  }

  //-- Add attachment method --//
  @override
  addAttachment({required BuildContext context}) {
    // Attach file in user phone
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

  @override
  dispose() {
    descriptionController.dispose();
    super.dispose();
  }

  @override
  void onClose() {
    pickedFiles = <PlatformFile>[].obs;
    filesSizes = <String>[].obs;
    filesA = [];
    super.onClose();
  }
}
