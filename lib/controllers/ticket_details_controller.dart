import 'dart:developer';
import 'package:csm_app/controllers/home_layout_controller.dart';
import 'package:csm_app/data/data_source/remote/api_constants.dart';
import 'package:csm_app/data/models/notes_model.dart';
import 'package:csm_app/data/models/ticket_details_model.dart';
import 'package:get/get.dart';
import '../core/values/values.dart';
import '../data/data_source/remote/dio_helper.dart';
import '../data/models/cutomer_info_model.dart';

abstract class TicketDetailsController extends GetxController {
  getTicketDetails();

  // add note to ticket
  addNoteToTicket();
  // get ticket notes
  getTicketNotes();

}

class TicketDetailsControllerImp extends TicketDetailsController {
  late String guiId;
  late String id;
  late String incidentType;
  CustomerInfoModel? customerInfoModel;
  HomeLayoutControllerImp homeLayoutController = Get.find();

  @override
  void onInit() {
    guiId = Get.arguments['guiId'];
    id = Get.arguments['id'];
    incidentType = Get.arguments['incidentType'];
    customerInfoModel = homeLayoutController.customerInfoModel;
    getTicketDetails();
    getTicketNotes();
    super.onInit();
  }

//Add Request Note Body :
// requestId, authorId, noteTxt
// + note Attachment (file)
// -- add request note method --//
  @override
  addNoteToTicket() {
    //DioHelper.postData(
    //   url: "",
    //   data: {
    //     "cn": ticketId,
    //   },
    //   token: loginControllerImp.loginToken?? "",
    // ).then((value) {
    //   categoryModel = DigitalCategoryModel.fromJson(value.data);
    //   print(categoryModel);
    //   print(categoryModel!.data!.length);  // list of categories
    //   categoriesList = categoryModel!.data;
    //   update();
    // }).catchError((error) {
    //   print(error.toString());
    // });
  }

  late TicketDetailsModel ticketDetailsModel;

  // Rx<TicketDetailsData>? ticketDetailsData = TicketDetailsData().obs;

  final _dataStream = Rx<TicketDetailsData>(TicketDetailsData());
  TicketDetailsData get ticketDetailsData => _dataStream.value;

  @override
  getTicketDetails() {
    DioHelper.getData(
      url: incidentType == "request"
          ? ApiConstants.getRequestDetailsPath(id: guiId)
          : ApiConstants.getIncidentDetailsPath(id: guiId),
      token: pToken,
    ).then((value) {
      ticketDetailsModel = TicketDetailsModel.fromJson(value.data);
      _dataStream.value = ticketDetailsModel.data!.first;
    }).catchError((error) {
      log(error.toString());
    });
  }

  late NotesModel notesModel;
  List<NoteData> ticketNotes = [];

  @override
  getTicketNotes() {
    DioHelper.getData(
      url: incidentType == "request"
          ? ApiConstants.getRequestNotesPath(id: id)
          : ApiConstants.getIncidentNotesPath(id: id),
      token: pToken,
    ).then((value) {
      notesModel = NotesModel.fromJson(value.data);
      ticketNotes = notesModel.data!;
      print("the length of ticket notes is ${ticketNotes.length}");
      update();
    }).catchError((error) {
      log(error.toString());
    });
  }
}
