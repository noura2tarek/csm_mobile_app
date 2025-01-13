import 'package:csm_app/controllers/open_tickets/open_tickets_controller.dart';
import 'package:csm_app/core/localization/locale_controller.dart';
import 'package:csm_app/data/data_source/remote/api_constants.dart';
import 'package:csm_app/data/models/notes_model.dart';
import 'package:csm_app/data/models/ticket_details_model.dart';
import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';
import '../../core/functions/functions.dart';
import '../../core/utils/app_routes.dart';
import '../../data/data_source/remote/dio_helper.dart';
import '../../data/data_source/static/values/values.dart';
import '../../data/models/customer_info_model.dart';
import '../../view/widgets/default_snack_bar.dart';
import '../home/home_layout_controller.dart';

abstract class TicketDetailsController extends GetxController {
  //get ticket details
  getTicketDetails();

  // go to add note route
  goToAddNote();

  // get ticket notes
  getTicketNotes();

  // escalate  ticket
  escalateTicket({required BuildContext context});

  // re open ticket
  reopenTicket({required BuildContext context});

  // cancel ticket
  cancelTicket({required BuildContext context});

  // On Refresh
  Future<void> onRefresh();
}

class TicketDetailsControllerImp extends TicketDetailsController {
  late String guiId;
  late String id;
  late String ticketType;
  CustomerInfoModel? customerInfoModel;
  late HomeLayoutControllerImp homeLayoutController;
  late OpenTicketsControllerImp openTicketsController;
  late LocaleController localeController;

  @override
  void onInit() {
    guiId = Get.arguments['guiId'];
    id = Get.arguments['id'];
    ticketType = Get.arguments['ticketType'];
    homeLayoutController = Get.find<HomeLayoutControllerImp>();
    customerInfoModel = homeLayoutController.customerInfoModel;
    openTicketsController = Get.find<OpenTicketsControllerImp>();
    localeController = Get.find<LocaleController>();
    super.onInit();
  }

  @override
  void onReady() {
    getTicketDetails();
    super.onReady();
  }

  // -- Get Ticket Details method --//
  TicketDetailsModel? ticketDetailsModel;
  TicketDetailsData? ticketDetailsData;

  bool isLoading = false;

  @override
  getTicketDetails() {
    isLoading = true;
    update();
    DioHelper.getData(
      url: ticketType == "request"
          ? ApiConstants.getRequestDetailsPath(id: guiId)
          : ApiConstants.getIncidentDetailsPath(id: guiId),
      token: pToken,
      lang: (localeController.languageValue == 'English') ? 'en' : 'ar',
    ).then((value) {
      ticketDetailsModel = TicketDetailsModel.fromJson(value.data);
      ticketDetailsData = ticketDetailsModel!.data!.first;
      getTicketNotes();
    }).catchError((error) {
      isLoading = false;
      update();
    });
  }

// -- Get Ticket Notes method --//
  NotesModel? notesModel;
  List<NoteData> ticketNotes = [];
  bool notesLoading = false;

  @override
  getTicketNotes() {
    notesLoading = true;
    update();
    DioHelper.getData(
      url: ticketType == "request"
          ? ApiConstants.getRequestNotesPath(id: id)
          : ApiConstants.getIncidentNotesPath(id: id),
      token: pToken,
      lang: (localeController.languageValue == 'English') ? 'en' : 'ar',
    ).then((value) {
      isLoading = false;
      notesLoading = false;
      notesModel = NotesModel.fromJson(value.data);
      ticketNotes = notesModel!.data!;
      update();
    }).catchError((error) {
      isLoading = false;
      notesLoading = false;
      update();
    });
  }

  // -- Go to add note route --//
  @override
  goToAddNote() {
    Get.toNamed(AppRoutes.addNoteRoute, arguments: {
      'ticketType': ticketType,
      'id': id,
    });
  }

  //-- Cancel ticket method --//
  @override
  cancelTicket({required BuildContext context}) {
    // close the dialog
    Navigator.pop(context);
    //Get.back();
    DioHelper.patchData(
      url: ticketType == "request"
          ? ApiConstants.cancelRequestPath(id: id)
          : ApiConstants.cancelIncidentPath(id: id),
      token: pToken,
      lang: (localeController.languageValue == 'English') ? 'en' : 'ar',
    ).then((value) {
      // go back to previous route
      Navigator.pop(context);
      // Show snack bar
      // Request Canceled Successfully
      defaultSnackBar(
          message: "${value.data['message']}",
          color: chooseToastColor(ToastStates.SUCCESS));
      // Call get open tickets again
      openTicketsController.getOpenTickets();
    }).catchError((error) {});
  }

  //-- Escalate ticket method --//
  @override
  escalateTicket({required BuildContext context}) {
    // close the dialog
    //Get.back();
    Navigator.pop(context);
    DioHelper.patchData(
      url: ticketType == "request"
          ? ApiConstants.escalateRequestPath(id: id)
          : ApiConstants.escalateIncidentPath(id: id),
      token: pToken,
      lang: (localeController.languageValue == 'English') ? 'en' : 'ar',
    ).then((value) {
      // Show snack bar
      // Request escalated Successfully
      defaultSnackBar(
          message: "${value.data['message']}",
          color: chooseToastColor(ToastStates.SUCCESS));
      // get ticket details & open tickets again
      getTicketDetails();
      openTicketsController.getOpenTickets();
    }).catchError((error) {});
  }

  //-- Reopen ticket method --//
  @override
  reopenTicket({required BuildContext context}) {
    // close the dialog
    //Get.back();
    Navigator.pop(context);
    DioHelper.patchData(
      url: ticketType == "request"
          ? ApiConstants.reopenRequestPath(id: id)
          : ApiConstants.reopenIncidentPath(id: id),
      token: pToken,
      lang: (localeController.languageValue == 'English') ? 'en' : 'ar',
    ).then((value) {
      // Show snack bar
      // Request reopened Successfully
      defaultSnackBar(
          message: "${value.data['message']}",
          color: chooseToastColor(ToastStates.SUCCESS));
      // get ticket details & open tickets again
      getTicketDetails();
      openTicketsController.getOpenTickets();
    }).catchError((error) {});
  }

  @override
  Future<void> onRefresh() async {
    await Future.delayed(const Duration(milliseconds: 1000));
    getTicketDetails();
  }

  @override
  void onClose() {
    ticketDetailsModel = null;
    notesModel = null;
    super.onClose();
  }
}
