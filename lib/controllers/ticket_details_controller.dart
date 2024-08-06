import 'dart:developer';
import 'package:csm_app/data/data_source/remote/api_constants.dart';
import 'package:csm_app/data/models/ticket_details_model.dart';
import 'package:get/get.dart';
import '../core/values/values.dart';
import '../data/data_source/remote/dio_helper.dart';

abstract class TicketDetailsController extends GetxController {
  getTicketDetails();

  // add note to ticket
  addNoteToTicket();

// get  request notes method
// gte incident notes method
}

class TicketDetailsControllerImp extends TicketDetailsController {
  late String guiId;
  late String incidentType;

  @override
  void onInit() {
    guiId = Get.arguments['guiId'];
    incidentType = Get.arguments['incidentType'];
    getTicketDetails();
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
  Rx<TicketDetailsData>? ticketDetailsData = TicketDetailsData().obs;

  @override
  getTicketDetails() {
    DioHelper.getData(
      url: incidentType == "request"
          ? ApiConstants.getRequestDetailsPath(id: guiId)
          : ApiConstants.getIncidentDetailsPath(id: guiId),
      token: pToken,
    ).then((value) {
      ticketDetailsModel = TicketDetailsModel.fromJson(value.data);
      ticketDetailsData?.value = ticketDetailsModel.data!.first;
    }).catchError((error) {
      log(error.toString());
    });
  }
}
