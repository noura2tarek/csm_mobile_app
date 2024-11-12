import 'dart:developer';
import 'package:csm_app/controllers/home_layout_controller.dart';
import 'package:csm_app/core/localization/locale_controller.dart';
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

  refreshCancel({required TextEditingController controller});
  goToTicketDetails(
      {required String? guiId,
      required String? ticketType,
      required String? id});
}

class SearchControllerImp extends SearchController {
  late TextEditingController searchController;
  late TicketsModel ticketsModel;

  RxList<TicketData> ticketsList = <TicketData>[].obs;
  late HomeLayoutControllerImp homeLayoutController;
  late LocaleController localeController;
  List<String> stringItems = [];
 // String  language = 'English';
  @override
  void onInit() {
    searchController = TextEditingController();
    homeLayoutController = Get.find();
    localeController = Get.find();
   // language = localeController.languageValue;
    stringItems = homeLayoutController.stringItems;
    super.onInit();
  }

  Rx<String> noResults = ''.obs;

  //-- Search method --//
  @override
  search({required String? searchString}) {
    ticketsList.value = <TicketData>[].obs;
    noResults('');
    DioHelper.getData(
            url: ApiConstants.searchTicketPath(
              itemName: (searchString == null || searchString.isEmpty)
                  ? "item"
                  : searchString,
            ),
            // get token from public variables
            token: pToken,
            lang: (localeController.languageValue == 'English') ? 'en' : 'ar',
    )
        .then((value) {
      ticketsModel = TicketsModel.fromJson(value.data);
      ticketsList.value = ticketsModel.data!;
    }).catchError((error) {
      noResults('143'.tr);
      log("error occured=============");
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

  bool cancelView = false;
  @override
  refreshCancel({required TextEditingController controller}){
    if(controller.text.isEmpty) {
      cancelView = false;
    } else {
      cancelView = true;
    }
    update();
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
