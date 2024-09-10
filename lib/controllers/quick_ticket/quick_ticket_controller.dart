import 'dart:developer';
import 'dart:io';
//import 'dart:html';
//import 'dart:typed_data';
import 'package:csm_app/core/localization/locale_controller.dart';
import 'package:csm_app/core/values/values.dart';
import 'package:csm_app/data/data_source/remote/api_constants.dart';
import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:dio/dio.dart' as diop;
import '../../core/functions/functions.dart';
import '../../core/utils/app_routes.dart';
import '../../core/utils/app_strings_en.dart';
import '../../data/data_source/remote/dio_helper.dart';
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
  addAttachment();
  // -- Remove attachment -- //
  removeFileAttachment({required int index});
}

class QuickTicketControllerImp extends QuickTicketController {
  String urgencyValue = AppStringsEn.low;
  String ticketTypeValue = AppStringsEn.request;
  late TextEditingController descriptionController;
  late OpenTicketsControllerImp openTicketsController;
  late bool attachEnabled;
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
    attachEnabled = true;
  }

  // ------ Submit quick ticket ----- //

  @override
  submitQuickTicket({required String description}) {
    //  final reader = FileReader();
    //  // form data object to upload file
    // diop.FormData formData = diop.FormData();
    // if (pickedFiles.isNotEmpty) {
    //   reader.readAsArrayBuffer(pickedFiles[0]);
    //   reader.onLoadEnd.listen((e) async {
    //     formData = diop.FormData.fromMap({
    //             'attachment': diop.MultipartFile.fromBytes(
    //               reader.result as Uint8List,
    //               filename: pickedFiles[0].name,
    //             ),
    //             "description": description,
    //             "urgency": urgencyValue,
    //           });
    //     postQuickTicket(formData: formData);
    //   });
    // }

    diop.FormData formData = diop.FormData.fromMap({
      "attachment": (pickedFiles.isNotEmpty)
          ? diop.MultipartFile.fromFileSync(
              pickedFiles[0].path!,
              filename: pickedFiles[0].name,
            )
          : "",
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
    }).catchError((error) {
      log(error.toString());
    });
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
  addAttachment() {
    // Add attachment method in web
    // Create a file input element
    // final input = FileUploadInputElement()
    //   //..accept = 'image/*'
    //   ..multiple = false;
    // // Listen for file selection
    // input.click();
    // input.onChange.listen((e) async {
    //   final files = input.files;
    //   if (files!.isEmpty) return;
    //
    //   final file = files[0];
    //   String formattedSize = getFileSizeString(bytes: file.size);
    //   print(file.name);
    //   print(file.type);
    //   pickedFiles.add(file);
    //   filesSizes.add(formattedSize);
    //   attachEnabled = false;
    //   update();
    //  // filesA.add(file);
    // });

    // Attach file in user phone
    pickFile().then((file) async {
      if (file != null) {
        print(file.name);
        String formattedSize = getFileSizeString(bytes: file.size);
        log(formattedSize);
        print(file.extension);
        pickedFiles.add(file);
        filesSizes.add(formattedSize);
        filesA.add(File(file.path!));
        attachEnabled = false;
        update();
      }
    });
  }

  @override
  removeFileAttachment({required int index}) {
    removeFile(pickedFiles: pickedFiles, index: index);
    attachEnabled = true;
    update();
  }

  @override
  dispose() {
    descriptionController.dispose();
    super.dispose();
  }
}
