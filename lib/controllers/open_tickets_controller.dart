import 'dart:developer';
import 'package:csm_app/core/values/values.dart';
import 'package:csm_app/data/data_source/remote/api_constants.dart';
import 'package:csm_app/data/models/open_tickets_model.dart';
import 'package:get/get.dart';
import '../core/utils/app_routes.dart';
import '../data/data_source/remote/dio_helper.dart';

abstract class OpenTicketsController extends GetxController {
  getOpenTickets();

  goToTicketDetails({required String guiId, required String incidentType});
}

class OpenTicketsControllerImp extends OpenTicketsController {
  late OpenTicketsModel openTicketsModel;
  RxList<TicketData>? ticketsList = <TicketData>[].obs;

  @override
  void onInit() {
    getOpenTickets();
    super.onInit();
  }

  @override
  getOpenTickets() {
    DioHelper.getStreamData(
      url: ApiConstants.myOpenTicketsPath,
      token: pToken,
    ).then((value) {
      print(value.data);
      openTicketsModel = OpenTicketsModel.fromJson(value.data);
      // length of tickets list
      log("length of tickets list  ${openTicketsModel.data!.length}");
      ticketsList?.value = openTicketsModel.data!;
    }).catchError((error) {
      log(error.toString());
    });
  }

  @override
  goToTicketDetails({required String? guiId, required String? incidentType}) {
    // nav to request details
    Get.toNamed(AppRoutes.ticketDetailsRoute, arguments: {
      'guiId' : guiId,
      'incidentType' : incidentType,
    });
  }
}
