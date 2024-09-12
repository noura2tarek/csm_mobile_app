import 'dart:developer';
//import 'dart:io';
//import 'dart:html';
//import 'dart:typed_data';
import 'package:csm_app/controllers/home_layout_controller.dart';
import 'package:csm_app/controllers/open_tickets/open_tickets_controller.dart';
import 'package:csm_app/core/localization/locale_controller.dart';
import 'package:csm_app/data/data_source/remote/api_constants.dart';
import 'package:csm_app/data/models/notes_model.dart';
import 'package:csm_app/data/models/ticket_details_model.dart';
import 'package:get/get.dart';
import '../../core/functions/functions.dart';
import '../../core/utils/app_routes.dart';
import '../../core/values/values.dart';
import '../../data/data_source/remote/dio_helper.dart';
import '../../data/models/customer_info_model.dart';
import '../../view/widgets/default_snack_bar.dart';

abstract class TicketDetailsController extends GetxController {
  //get ticket details
  getTicketDetails();
  // go to add note route
  goToAddNote();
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
}

class TicketDetailsControllerImp extends TicketDetailsController {
  late String guiId;
  late String id;
  late String ticketType;
  late String authorId;
  CustomerInfoModel? customerInfoModel;
  late HomeLayoutControllerImp homeLayoutController;
  late OpenTicketsControllerImp openTicketsController;
  late LocaleController localeController;

  @override
  void onInit() {
    guiId = Get.arguments['guiId'];
    id = Get.arguments['id'];
    ticketType = Get.arguments['ticketType'];
    homeLayoutController = Get.find();
    customerInfoModel = homeLayoutController.customerInfoModel;
    openTicketsController = Get.find();
    localeController = Get.find();
    getTicketDetails();
    getTicketNotes();
    super.onInit();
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
    Get.toNamed(AppRoutes.addNoteRoute , arguments: {
      'ticketType' : ticketType,
      'id' : id,
    });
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

  //
  // //-- Get download path method --//
  // Future<String?> getDownloadPath() async {
  //   Directory? directory;
  //
  //   try {
  //      if (Platform.isIOS) {
  //      directory = await getApplicationDocumentsDirectory();
  //     } else {
  //       directory = Directory('/storage/emulated/0/Download');
  //       // Put file in global download folder, if for an unknown reason it didn't exist, we fallback
  //       // ignore: avoid_slow_async_io
  //       if (!await directory.exists()) {
  //         directory = await getApplicationDocumentsDirectory(); //getExternalStorageDirectory
  //       }
  //      }
  //   } catch (err) {
  //     print("Cannot get download folder path");
  //   }
  //   return directory?.path; //  directory?.path;
  // }
  //
  // RxBool downloadComplete = false.obs;
  // String filePathString = '';
  //
  // //--  Download note method --//
  // @override
  // downloadNote({required String noteAttachment}) async {
  //   if (await Permission.storage.request().isGranted) {
  //     try {
  //       // Get the directory to store the downloaded file
  //       // Directory? directory = await getDownloadsDirectory();
  //       String? directory = await getDownloadPath();
  //       String filePath = '$directory/$noteAttachment';
  //       filePathString = filePath;
  //       // Make a request to download the file //
  //       DioHelper.downloadFile(
  //         url: ticketType == "request"
  //             ? ApiConstants.downloadRequestNotePath(
  //                 requestId: id, noteAttachment: noteAttachment)
  //             : ApiConstants.downloadIncidentNotePath(
  //                 incidentId: id, noteAttachment: noteAttachment),
  //         savePath: filePath,
  //         token: pToken,
  //       ).then((value) {
  //         if (value.statusCode == 200) {
  //           print('File downloaded successfully to $filePath');
  //           downloadComplete(true);
  //           defaultSnackBar(
  //               message:
  //                   "File downloaded successfully in your downloads folder",
  //               color: chooseToastColor(ToastStates.SUCCESS));
  //         } else {
  //
  //           print('Failed to download file: ${value.statusCode}');
  //           downloadComplete(false);
  //           defaultSnackBar(
  //               message: "Failed to download file",
  //               color: chooseToastColor(ToastStates.ERROR));
  //         }
  //       }).catchError((error) {
  //         print('Error downloading file: $error');
  //         defaultSnackBar(
  //             message: "Error downloading file",
  //             color: chooseToastColor(ToastStates.ERROR));
  //       });
  //     } catch (e) {
  //       print('Error downloading file: $e');
  //     }
  //   }
  // }
  //
  // //-- Open file --//
  // @override
  // openFile() async {
  //   //Support for custom add types
  //   final Map? types;
  //   if (Platform.isAndroid) {
  //     types = {
  //       ".pdf": "application/pdf",
  //       ".dwg": "application/x-autocad",
  //       ".doc": "application/msword",
  //       ".docx":
  //           "application/vnd.openxmlformats-officedocument.wordprocessingml.document",
  //       ".ppt": "application/vnd.ms-powerpoint",
  //       ".jpeg": "image/jpeg",
  //       ".jpg": "image/jpeg",
  //       ".png": "image/png",
  //       ".xml": "text/plain",
  //     };
  //   } else {
  //     types = {
  //       ".pdf": "com.adobe.pdf",
  //       ".doc": "com.microsoft.word.doc",
  //       ".docx":
  //           "application/vnd.openxmlformats-officedocument.wordprocessingml.document",
  //       ".jpeg": "public.jpeg",
  //       ".jpg": "public.jpeg",
  //       ".png": "public.png",
  //       ".xml": "text/plain",
  //       ".ppt": "com.microsoft.powerpoint.​ppt"
  //     };
  //   }
  //
  //   final extension = path.extension(filePathString);
  //   await OpenFile.open(filePathString);
  //
  //   // //final String filePath = testFile.absolute.path;
  //   // final Uri uri = Uri.file(filePathString);
  //   //
  //   // if (!File(uri.toFilePath()).existsSync()) {
  //   //   throw Exception('$uri does not exist!');
  //   // }
  //   // await launchUrl(uri);
  // }

  @override
  void onClose() {
    ticketDetailsModel = null;
    notesModel = null;
    super.onClose();
  }
}
