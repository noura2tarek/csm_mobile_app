import 'dart:developer';
import 'package:csm_app/core/values/values.dart';
import 'package:csm_app/data/data_source/remote/api_constants.dart';
import 'package:csm_app/data/models/open_tickets_model.dart';
import 'package:get/get.dart';
import '../../core/utils/app_routes.dart';
import '../../data/data_source/remote/dio_helper.dart';

abstract class OpenTicketsController extends GetxController {
  getOpenTickets();
  // On refresh
  Future<void> onRefresh();
  goToTicketDetails({
    required String guiId,
    required String incidentType,
    required String? id,
  });
}

class OpenTicketsControllerImp extends OpenTicketsController {
  late TicketsModel openTicketsModel;
  //RxList<TicketData>? ticketsList = <TicketData>[].obs;

  //final _dataStream = Rx<List<TicketData>>([]);
  //List<TicketData> get ticketsList => _dataStream.value;
  List<TicketData> ticketsList = [];
  @override
  void onInit() {
    getOpenTickets();
    super.onInit();
  }

  @override
  getOpenTickets() {
    DioHelper.getData(
      url: ApiConstants.myOpenTicketsPath,
      token: pToken,
    ).then((value) {
      print(value.data);
      openTicketsModel = TicketsModel.fromJson(value.data);
      // length of tickets list
      log("length of tickets list  ${openTicketsModel.data!.length}");
      ticketsList = openTicketsModel.data!;
      update();
      // _dataStream.value = openTicketsModel.data!;
    }).catchError((error) {
      log(error.toString());
    });
  }

  @override
  goToTicketDetails(
      {required String? guiId,
      required String? incidentType,
      required String? id}) {
    // nav to request details
    Get.toNamed(AppRoutes.ticketDetailsRoute, arguments: {
      'guiId': guiId,
      'id': id,
      'incidentType': incidentType,
    });
  }

  @override
  Future<void> onRefresh() async {
    await Future.delayed(const Duration(milliseconds: 1000));
    getOpenTickets();
    update();
  }
}
