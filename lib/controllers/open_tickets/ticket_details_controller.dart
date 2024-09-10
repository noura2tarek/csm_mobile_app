import 'dart:developer';
import 'dart:io';
//import 'dart:html';
//import 'dart:typed_data';
import 'package:csm_app/controllers/home_layout_controller.dart';
import 'package:csm_app/controllers/open_tickets/open_tickets_controller.dart';
import 'package:csm_app/core/localization/locale_controller.dart';
import 'package:csm_app/data/data_source/remote/api_constants.dart';
import 'package:csm_app/data/models/notes_model.dart';
import 'package:csm_app/data/models/ticket_details_model.dart';
import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';
//import 'package:flutter_file_downloader/flutter_file_downloader.dart';
import 'package:get/get.dart';
import '../../core/functions/functions.dart';
import '../../core/utils/app_routes.dart';
import '../../core/values/values.dart';
import '../../data/data_source/remote/dio_helper.dart';
import 'package:dio/dio.dart' as diop;
import '../../data/models/customer_info_model.dart';
import '../../view/widgets/default_snack_bar.dart';
import 'package:path_provider/path_provider.dart';

abstract class TicketDetailsController extends GetxController {
  //get ticket details
  getTicketDetails();
  // go to add note route
  goToAddNote();
  //pick file
  pickFileAttachment();
  // add note to ticket
  addNoteToTicket({required String noteTxt});
  // post note
  postNote({required diop.FormData formData});
  // remove file attachment
  removeFileAttachment({required int index});
  // get ticket notes
  getTicketNotes();
  // escalate  ticket
  escalateTicket();
  // re open ticket
  reopenTicket();
  // cancel ticket
  cancelTicket();
  // On Refresh
  Future<void> onRefresh();
  // Download note
  downloadNote({required String noteAttachment});
}

class TicketDetailsControllerImp extends TicketDetailsController {
  late String guiId;
  late String id;
  late String ticketType;
  late String authorId;
  late bool attachEnabled;
  CustomerInfoModel? customerInfoModel;
  late TextEditingController noteController;
  late HomeLayoutControllerImp homeLayoutController;
  late OpenTicketsControllerImp openTicketsController;
  late LocaleController localeController;

  // picked file variables
  late RxList<PlatformFile> pickedFiles;
  late RxList<String> filesSizes;
  late List<File> filesA;

  @override
  void onInit() {
    guiId = Get.arguments['guiId'];
    id = Get.arguments['id'];
    ticketType = Get.arguments['ticketType'];
    noteController = TextEditingController();
    attachEnabled = true;
    homeLayoutController = Get.find();
    customerInfoModel = homeLayoutController.customerInfoModel;
    openTicketsController = Get.find();
    localeController = Get.find();
    pickedFiles = <PlatformFile>[].obs;
    filesSizes = <String>[].obs;
    filesA = [];
    getTicketDetails();
    getTicketNotes();
    super.onInit();
  }

  // -- Add request note method --//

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
      getTicketNotes();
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

  // -- Get Ticket Details method --//
  TicketDetailsModel? ticketDetailsModel;
  TicketDetailsData? ticketDetailsData;

  @override
  getTicketDetails() {
    DioHelper.getData(
      url: ticketType == "request"
          ? ApiConstants.getRequestDetailsPath(id: guiId)
          : ApiConstants.getIncidentDetailsPath(id: guiId),
      token: pToken,
    ).then((value) {
      ticketDetailsModel = TicketDetailsModel.fromJson(value.data);
      ticketDetailsData = ticketDetailsModel!.data!.first;
      update();
    }).catchError((error) {
      log(error.toString());
    });
  }

// -- Get Ticket Notes method --//
  NotesModel? notesModel;
  List<NoteData> ticketNotes = [];

  @override
  getTicketNotes() {
    DioHelper.getData(
      url: ticketType == "request"
          ? ApiConstants.getRequestNotesPath(id: id)
          : ApiConstants.getIncidentNotesPath(id: id),
      token: pToken,
    ).then((value) {
      notesModel = NotesModel.fromJson(value.data);
      ticketNotes = notesModel!.data!;
      log("the length of ticket notes is ${ticketNotes.length}");
      update();
    }).catchError((error) {
      log(error.toString());
    });
  }

  // -- Go to add note route --//
  @override
  goToAddNote() {
    Get.toNamed(AppRoutes.addNoteRoute);
  }

  //-- Cancel ticket method --//
  @override
  cancelTicket() {
    // close the dialog
    Get.back();
    DioHelper.patchData(
      url: ticketType == "request"
          ? ApiConstants.cancelRequestPath(id: id)
          : ApiConstants.cancelIncidentPath(id: id),
      token: pToken,
      lang: (localeController.languageValue == 'English') ? 'en' : 'ar',
    ).then((value) {
      print(value.data);
      // go back to previous route
      Get.back();
      // Show snack bar
      // Request Canceled Successfully
      defaultSnackBar(
          message: "${value.data['message']}",
          color: chooseToastColor(ToastStates.SUCCESS));
      // Call get open tickets again
      openTicketsController.getOpenTickets();
    }).catchError((error) {
      log(error.toString());
    });
  }

  //-- Escalate ticket method --//
  @override
  escalateTicket() {
    // close the dialog
    Get.back();
    DioHelper.patchData(
      url: ticketType == "request"
          ? ApiConstants.escalateRequestPath(id: id)
          : ApiConstants.escalateIncidentPath(id: id),
      token: pToken,
      lang: (localeController.languageValue == 'English') ? 'en' : 'ar',
    ).then((value) {
      print(value.data);
      // Show snack bar
      // Request escalated Successfully
      defaultSnackBar(
          message: "${value.data['message']}",
          color: chooseToastColor(ToastStates.SUCCESS));
      // get ticket details & open tickets again
      getTicketDetails();
      openTicketsController.getOpenTickets();
    }).catchError((error) {
      log(error.toString());
    });
  }

  //-- Reopen ticket method --//
  @override
  reopenTicket() {
    // close the dialog
    Get.back();
    DioHelper.patchData(
      url: ticketType == "request"
          ? ApiConstants.reopenRequestPath(id: id)
          : ApiConstants.reopenIncidentPath(id: id),
      token: pToken,
      lang: (localeController.languageValue == 'English') ? 'en' : 'ar',
    ).then((value) {
      // print(value.data);
      // Show snack bar
      // Request reopened Successfully
      defaultSnackBar(
          message: "${value.data['message']}",
          color: chooseToastColor(ToastStates.SUCCESS));
      // get ticket details & open tickets again
      getTicketDetails();
      openTicketsController.getOpenTickets();
    }).catchError((error) {
      log(error.toString());
    });
  }

  @override
  Future<void> onRefresh() async {
    await Future.delayed(const Duration(milliseconds: 1000));
    getTicketDetails();
    getTicketNotes();
    update();
  }

  //-- Get download path method --//
  Future<String?> getDownloadPath() async {
    Directory? directory;
    try {
      if (Platform.isIOS) {
        directory = await getApplicationDocumentsDirectory();
      } else {
        directory = Directory('/storage/emulated/0/Download');
        // Put file in global download folder, if for an unknown reason it didn't exist, we fallback
        // ignore: avoid_slow_async_io
        if (!await directory.exists()) {
          directory = await getExternalStorageDirectory();
        }
      }
    } catch (err) {
      print("Cannot get download folder path");
    }
    return directory?.path;
  }

  //--  Download note method --//
  @override
  downloadNote({required String noteAttachment}) async {
    try {
      // Get the directory to store the downloaded file
      // Directory? directory = await getDownloadsDirectory();
      String? directory = await getDownloadPath();
      String filePath = '$directory/$noteAttachment';

      // Using file downloader package //
      // FileDownloader.downloadFile(
      //     url: "https://tinypng.com/images/social/website.jpg",
      //     name: "PANDA",//(optional)
      //     notificationType: NotificationType.all,
      //     //subPath: "your/desired/sub/path",
      //     onDownloadCompleted: (String path) {
      //       print('FILE DOWNLOADED TO PATH: $path');
      //     },
      //     onDownloadError: (String error) {
      //       print('DOWNLOAD ERROR: $error');
      //     });
      // Make a request to download the file //
      DioHelper.downloadFile(
        url: ticketType == "request"
            ? ApiConstants.downloadRequestNotePath(
                requestId: id, noteAttachment: noteAttachment)
            : ApiConstants.downloadIncidentNotePath(
                incidentId: id, noteAttachment: noteAttachment),
        savePath: filePath,
        token: pToken,
      ).then((value) {
        if (value.statusCode == 200) {
          print('File downloaded successfully to $filePath');
          update();
          defaultSnackBar(
              message: "File downloaded successfully in your downloads folder",
              color: chooseToastColor(ToastStates.SUCCESS));
        } else {
          print('Failed to download file: ${value.statusCode}');
          defaultSnackBar(
              message: "Failed to download file",
              color: chooseToastColor(ToastStates.ERROR));
        }
      }).catchError((error) {
        print('Error downloading file: $error');
        defaultSnackBar(
            message: "Error downloading file",
            color: chooseToastColor(ToastStates.ERROR));
      });
    } catch (e) {
      print('Error downloading file: $e');
    }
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
    ticketDetailsModel = null;
    notesModel = null;
    attachEnabled = true;
    pickedFiles = <PlatformFile>[].obs;
    filesSizes = <String>[].obs;
    filesA = [];
    super.onClose();
  }
}
