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
//import 'dart:html' as html; // For web file handling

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
  late RxList<PlatformFile> pickedFiles;
  late RxList<String> filesSizes;
  late RxList<File> filesA;

  @override
  void onInit() {
    noteController = TextEditingController();
    localeController = Get.find();
    ticketDetailsController = Get.put(TicketDetailsControllerImp());
    ticketType = Get.arguments['ticketType'];
    id = Get.arguments['id'];
    pickedFiles = <PlatformFile>[].obs;
    filesSizes = <String>[].obs;
    filesA = <File>[].obs;
    super.onInit();
  }

  //  Pick file //
  @override
  addFileAttachment({required BuildContext context}) {
    // add attachment method in web
    // html.FileUploadInputElement uploadInput = html.FileUploadInputElement();
    // uploadInput.multiple = true; // Allow multiple file selection
    // uploadInput.accept =
    //     'image/*'; // You can set accepted file types here, e.g., only images
    //
    // uploadInput.click(); // Open file picker dialog
    //
    // // Listen to when the files are selected
    // uploadInput.onChange.listen((e) {
    //   final files = uploadInput.files;
    //   if (files != null) {
    //     filesA.value = files;
    //     //uploadMultipleFilesNote(files: files, noteTxt: '');
    //   }
    // });
    // pick file from phone
    pickFileAttachment(
      context: context,
      pickedFiles: pickedFiles,
      filesSizes: filesSizes,
    );
    update();
  }

  // add note multiple file in web
  uploadMultipleFilesNote({required String noteTxt}) async {
    diop.FormData formData = diop.FormData();
    // Create a list of MultipartFile
    List<diop.MultipartFile> fileList = [];

    // for (html.File file in filesA) {
    //   // Convert html.File to Blob and then to MultipartFile
    //   final reader = html.FileReader();
    //   reader.readAsArrayBuffer(file);
    //   await reader.onLoad.first; // Wait for the file to load
    //
    //   final fileBytes = reader.result as List<int>;
    //   diop.MultipartFile multipartFile = diop.MultipartFile.fromBytes(
    //     fileBytes,
    //     filename: file.name, // Use the original file name
    //   );
    //   fileList.add(multipartFile);
    // }
    formData = diop.FormData.fromMap({
      'noteAttachement': (fileList.isNotEmpty) ? fileList : null,
      "noteTxt": noteTxt,
      "authorId": pUserId,
      if (ticketType == 'request') 'requestId': id,
      if (ticketType == 'incident') 'incidentId': id,
    });
    postNote(formData: formData);
  }

  @override
  addNoteToTicket({required String noteTxt}) async {
    // from phone
    diop.FormData formData = diop.FormData();
    // Create a list of MultipartFile
    List<diop.MultipartFile> fileList = [];

    for (var file in pickedFiles) {
      // String fileName = basename(file.path);  // Get the file name from the file path
      fileList.add(diop.MultipartFile.fromFileSync(
        file.path!,
        filename: file.name,
      ));
    }
    //  'noteAttachement': (pickedFiles.isNotEmpty)
    //           ? diop.MultipartFile.fromFileSync(
    //               pickedFiles[0].path!,
    //               filename: pickedFiles[0].name,
    //             )
    //           : null,
    formData = diop.FormData.fromMap({
      'noteAttachement': (fileList.isNotEmpty) ? fileList : null,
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
      print('note added successfully');
      // if success
      // go back to previous route
      Get.back();
      // then show snack bar
      defaultSnackBar(
        message: "${value.data['message']}",
        color: chooseToastColor(ToastStates.SUCCESS),
      );
      // call get notes again //
      ticketDetailsController.getTicketNotes();
      pickedFiles = <PlatformFile>[].obs;
      filesSizes = <String>[].obs;
      noteController.text = '';
      update();
    }).catchError((error) {
      print('error occurred is $error');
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
    pickedFiles = <PlatformFile>[].obs;
    filesSizes = <String>[].obs;
    filesA = <File>[].obs;
    super.dispose();
  }

  @override
  void onClose() {
    pickedFiles = <PlatformFile>[].obs;
    filesSizes = <String>[].obs;
    filesA = <File>[].obs;
    super.onClose();
  }
}
