import 'dart:io';
import 'package:csm_app/controllers/open_tickets/ticket_details_controller.dart';
import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:dio/dio.dart' as diop;
import '../../core/functions/functions.dart';
import '../../core/localization/locale_controller.dart';
import '../../core/values/values.dart';
import '../../data/data_source/remote/api_constants.dart';
import '../../data/data_source/remote/dio_helper.dart';
import '../../view/widgets/default_snack_bar.dart';

abstract class AddNoteController extends GetxController {
  pickFileAttachment();
  addNoteToTicket({required String noteTxt});
  postNote({required diop.FormData formData});
  removeFileAttachment({required int index});
}

class AddNoteControllerImp extends AddNoteController {
  late bool attachEnabled;
  late TextEditingController noteController;
  late LocaleController localeController;
  late TicketDetailsControllerImp ticketDetailsController;
  late String ticketType;
  late String id;

  // picked file variables
  late RxList<PlatformFile> pickedFiles;
  late RxList<String> filesSizes;
  late List<File> filesA;

  @override
  void onInit() {
    noteController = TextEditingController();
    localeController = Get.find();
    ticketDetailsController = Get.put(TicketDetailsControllerImp());
    ticketType = Get.arguments['ticketType'];
    id = Get.arguments['id'];
    attachEnabled = true;
    pickedFiles = <PlatformFile>[].obs;
    filesSizes = <String>[].obs;
    filesA = [];
    super.onInit();
  }

  //  Pick file //
  @override
  pickFileAttachment() {
    // add attachment method in web
    // pick file from phone
    pickFile().then((file) async {
      if (file != null ) {
        /// todoo: delete print//
        print(file.size);
        String formattedSize = getFileSizeString(bytes: file.size);
        print(formattedSize);
        if(formattedSize.compareTo('0B') == 0) {

        }
        pickedFiles.add(file);
        filesSizes.add(formattedSize);
        filesA.add(File(file.path!));
        //attachEnabled = false;
        update();
      }
    });
  }

  @override
  addNoteToTicket({required String noteTxt}) {
    // from phone
    diop.FormData formData = diop.FormData.fromMap({
      'noteAttachement': (pickedFiles.isNotEmpty)
          ? diop.MultipartFile.fromFileSync(
              pickedFiles[0].path!,
              filename: pickedFiles[0].name,
            )
          : null,
      "noteTxt": noteTxt,
      "authorId": pUserId,
      if (ticketType == 'request') 'requestId': id,
      if (ticketType == 'incident') 'incidentId': id,
    });
    postNote(formData: formData);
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
      // then show snack bar
      defaultSnackBar(
          message: "${value.data['message']}",
          color: chooseToastColor(ToastStates.SUCCESS));
      // call get notes again //
      ticketDetailsController.getTicketNotes();
      pickedFiles = <PlatformFile>[].obs;
      filesSizes = <String>[].obs;
      noteController.text = '';
      update();
    }).catchError((error) {});
  }

// -- Remove Attachment method --//
  @override
  removeFileAttachment({required int index}) {
    removeFile(pickedFiles: pickedFiles, index: index);
    attachEnabled = true;
    update();
  }

  @override
  void dispose() {
    noteController.dispose();
    attachEnabled = true;
    pickedFiles = <PlatformFile>[].obs;
    filesSizes = <String>[].obs;
    filesA = [];
    super.dispose();
  }

  @override
  void onClose() {
    attachEnabled = true;
    pickedFiles = <PlatformFile>[].obs;
    filesSizes = <String>[].obs;
    filesA = [];
    super.onClose();
  }
}
