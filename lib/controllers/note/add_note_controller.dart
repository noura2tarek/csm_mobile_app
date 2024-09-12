import 'dart:developer';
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
    // Create a file input element
    // final input = FileUploadInputElement()..multiple = false;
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
    //   // filesA.add(file);
    // });
    // attachEnabled = false;
    // update();
    // pick file from phone
    pickFile().then((file) async {
      if (file != null) {
        print(file.name);
        String formattedSize = getFileSizeString(bytes: file.size);
        log(formattedSize);
        print(file.extension);
        print(file.path);
        pickedFiles.add(file);
        filesSizes.add(formattedSize);
        filesA.add(File(file.path!));
        attachEnabled = false;
        update();
      }
    });
  }

  @override
  addNoteToTicket({required String noteTxt}) {
    //final reader = FileReader();
    // form data object to upload file
    // diop.FormData formData = diop.FormData();
    // if (pickedFiles.isNotEmpty) {
    //   reader.readAsArrayBuffer(pickedFiles[0]);
    //   reader.onLoadEnd.listen((e) async {
    //     formData = diop.FormData.fromMap({
    //       'noteAttachement': diop.MultipartFile.fromBytes(
    //         reader.result as Uint8List,
    //         filename: pickedFiles[0].name,
    //       ),
    //       'noteTxt': noteTxt,
    //       'authorId': pUserId,
    //       if (ticketType == 'request') 'requestId': id,
    //       if (ticketType == 'incident') 'incidentId': id,
    //     });
    //     postNote(formData: formData);
    //   });
    // } else {
    //   formData = diop.FormData.fromMap({
    //     'noteAttachement': null,
    //     'noteTxt': noteTxt,
    //     'authorId': pUserId,
    //     if (ticketType == 'request') 'requestId': id,
    //     if (ticketType == 'incident') 'incidentId': id,
    //   });
    //   postNote(formData: formData);
    // }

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
      log("Note added successfully");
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
    }).catchError((error) {
      log(error.toString());
    });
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
