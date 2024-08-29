import 'dart:developer';
import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';
import '../../core/utils/app_routes.dart';
import '../../core/values/values.dart';
import '../../data/data_source/remote/api_constants.dart';
import '../../data/data_source/remote/dio_helper.dart';
import '../../data/models/tickets_model.dart';

abstract class SearchController extends GetxController {
  // Search method
  search({required String? searchString});

  goToTicketDetails(
      {required String? guiId,
      required String? ticketType,
      required String? id});
}

class SearchControllerImp extends SearchController {
  late TextEditingController searchController;
  late TicketsModel ticketsModel;

  RxList<TicketData> ticketsList = <TicketData>[].obs;

  @override
  void onInit() {
    searchController = TextEditingController();
    super.onInit();
  }

  //-- Search method --//
  @override
  search({required String? searchString}) {
    DioHelper.getData(
      url: ApiConstants.searchTicketPath(
        itemName: (searchString == null || searchString.isEmpty)
            ? "item"
            : searchString,
      ),
      // get token from public variables
      token: pToken,
    ).then((value) {
      ticketsModel = TicketsModel.fromJson(value.data);
      ticketsList.value = ticketsModel.data!;
      update();
    }).catchError((error) {
      log(error.toString());
    });
  }

  //-- Go to ticket details --//
  @override
  goToTicketDetails(
      {required String? guiId,
      required String? ticketType,
      required String? id}) {
    // nav to request details
    Get.toNamed(AppRoutes.ticketDetailsRoute, arguments: {
      'guiId': guiId,
      'id': id,
      'ticketType': ticketType,
    });
  }

  @override
  void dispose() {
    searchController.dispose();
    super.dispose();
  }

  @override
  void onClose() {
    ticketsList = <TicketData>[].obs;
    super.onClose();
  }
}
