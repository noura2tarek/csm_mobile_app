import 'dart:io';
import 'package:csm_app/core/localization/locale_controller.dart';
import 'package:csm_app/data/data_source/remote/api_constants.dart';
import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:dio/dio.dart' as diop;
import '../../core/functions/functions.dart';
import '../../core/utils/app_routes.dart';
import '../../core/utils/app_strings_en.dart';
import '../../data/data_source/remote/dio_helper.dart';
import '../../data/data_source/static/values/values.dart';
import '../../view/widgets/default_snack_bar.dart';
import '../open_tickets/open_tickets_controller.dart';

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
  late OpenTicketsControllerImp openTicketsController;
  late LocaleController localeController;

  // picked file variables
  late RxList<PlatformFile> pickedFiles;
  late RxList<String> filesSizes;
  late List<File> filesA;

  @override
  void onInit() {
    descriptionController = TextEditingController();
    super.onInit();
    openTicketsController = Get.find();
    localeController = Get.find();
    pickedFiles = <PlatformFile>[].obs;
    filesSizes = <String>[].obs;
    filesA = [];
  }

  // ------ Submit quick ticket ----- //

  @override
  submitQuickTicket({required String description}) {
    // Create a list of MultipartFile
    List<diop.MultipartFile> fileList = [];

    for (var file in pickedFiles) {
      // String fileName = basename(file.path);  // Get the file name from the file path
      fileList.add(diop.MultipartFile.fromFileSync(
        file.path!,
        filename: file.name,
      ));
    }

    diop.FormData formData = diop.FormData.fromMap({
      "attachment": (fileList.isNotEmpty) ? fileList : "",
      //empty string or null.
      "description": description,
      "urgency": urgencyValue,
    });
    postQuickTicket(formData: formData);
  }

  // ------ post Quick ticket ----- //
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
    ).then((value) {
      // call get open tickets again from open tickets controller
      openTicketsController.getOpenTickets();
      // show  Snack Bar submitted successfully
      defaultSnackBar(
          message: "${value.data['message']}",
          color: chooseToastColor(ToastStates.SUCCESS));
      // then nav back to home
      update();
      Get.offAllNamed(AppRoutes.homeLayoutRoute);
    }).catchError((error) {});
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
        context: context, pickedFiles: pickedFiles, filesSizes: filesSizes);
    update();
  }

  @override
  removeFileAttachment({required int index}) {
    removeFile(pickedFiles: pickedFiles, filesSizes: filesSizes, index: index);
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
