import 'dart:io';
import 'package:csm_app/controllers/open_tickets/ticket_details_controller.dart';
import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:dio/dio.dart' as diop;
import '../../core/functions/functions.dart';
import '../../core/localization/locale_controller.dart';
import '../../data/data_source/remote/api_constants.dart';
import '../../data/data_source/remote/dio_helper.dart';
import '../../data/data_source/static/values/values.dart';
import '../../view/widgets/default_snack_bar.dart';

abstract class AddNoteController extends GetxController {
  addFileAttachment({required BuildContext context});

  addNoteToTicket({required String noteTxt});

  postNote({required diop.FormData formData});

  removeFileAttachment({required int index});
}

class AddNoteControllerImp extends AddNoteController {
  late TextEditingController noteController;
  late LocaleController localeController;
  late TicketDetailsControllerImp ticketDetailsController;
  late String ticketType;
  late String id;

  // picked file variables
  late List<PlatformFile> pickedFiles;
  late List<String> filesSizes;
  late List<File> filesA;

  @override
  void onInit() {
    noteController = TextEditingController();
    localeController = Get.find<LocaleController>();
    ticketDetailsController = Get.put(TicketDetailsControllerImp());
    ticketType = Get.arguments['ticketType'];
    id = Get.arguments['id'];
    pickedFiles = <PlatformFile>[];
    filesSizes = <String>[];
    filesA = <File>[];
    super.onInit();
  }

  //  Pick file //
  @override
  addFileAttachment({required BuildContext context}) {
    // pick file from phone
    pickFileAttachment(
      context: context,
      pickedFiles: pickedFiles,
      filesSizes: filesSizes,
    ).then((value) => update());
  }

  @override
  addNoteToTicket({required String noteTxt}) async {
    // from phone
    diop.FormData formData = diop.FormData();
    // Create a list of MultipartFile
    List<diop.MultipartFile> fileList = [];
    if (pickedFiles.isNotEmpty) {
      for (var file in pickedFiles) {
        // Get the file name from the file path
        // String fileName = basename(file.path);
        fileList.add(diop.MultipartFile.fromFileSync(
          file.path!,
          filename: file.name,
        ));
      }
    }
    if (fileList.isNotEmpty || noteTxt.isNotEmpty) {
      formData = diop.FormData.fromMap({
        'noteAttachement': (fileList.isNotEmpty) ? fileList : null,
        "noteTxt": noteTxt,
        "authorId": pUserId,
        if (ticketType == 'request') 'requestId': id,
        if (ticketType == 'incident') 'incidentId': id,
      });
      postNote(formData: formData);
    } else {
      // go back to previous route
      Get.back();
      // then show snack bar empty note discarded
      defaultSnackBar(
        message: '179'.tr,
        color: chooseToastColor(ToastStates.NOTIFY),
      );
    }
  }

  //-- Post ticket note --//
  @override
  postNote({required diop.FormData formData}) {
    DioHelper.postFormData(
      url: ticketType == 'request'
          ? ApiConstants.addRequestNotePath
          : ApiConstants.addIncidentNotePath,
      data: formData,
      lang: (localeController.languageValue == 'English') ? 'en' : 'ar',
      token: pToken,
    ).then((value) {
      // if success
      // go back to previous route
      Get.back();
      // call get notes again //
      ticketDetailsController.getTicketNotes();
      pickedFiles = <PlatformFile>[].obs;
      filesSizes = <String>[].obs;
      noteController.text = '';
      update();
      // show snack bar
      defaultSnackBar(
        message: "${value.data['message']}",
        color: chooseToastColor(ToastStates.SUCCESS),
      );
    }).catchError((error) {
      // print('error occurred is $error');
    });
  }

// -- Remove Attachment method --//
  @override
  removeFileAttachment({required int index}) {
    removeFile(pickedFiles: pickedFiles, filesSizes: filesSizes, index: index);
    update();
  }

  @override
  void dispose() {
    noteController.dispose();
    pickedFiles = <PlatformFile>[];
    filesSizes = <String>[];
    filesA = <File>[];
    super.dispose();
  }

  @override
  void onClose() {
    pickedFiles = <PlatformFile>[];
    filesSizes = <String>[];
    filesA = <File>[];
    super.onClose();
  }
}
