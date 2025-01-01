import 'package:csm_app/core/localization/locale_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../core/utils/app_routes.dart';
import '../../data/data_source/remote/api_constants.dart';
import '../../data/data_source/remote/dio_helper.dart';
import '../../data/data_source/static/values/values.dart';
import '../../data/models/tickets_model.dart';
import '../home/home_layout_controller.dart';

abstract class SearchController extends GetxController {
  // Search method
  search({required String? searchString});

  void refreshCancel({required String searchString});

  cancelSearch({required TextEditingController controller});

  goToTicketDetails(
      {required String? guiId,
      required String? ticketType,
      required String? id});
}

class SearchControllerImp extends SearchController {
  late TextEditingController searchController;
  late TicketsModel ticketsModel;
  late RxList<TicketData> ticketsList;
  late HomeLayoutControllerImp homeLayoutController;
  late LocaleController localeController;
  List<String> stringItems = [];
  Rx<bool> isLoading = false.obs;

  @override
  void onInit() {
    searchController = TextEditingController();
    homeLayoutController = Get.find<HomeLayoutControllerImp>();
    localeController = Get.find<LocaleController>();
    ticketsList = <TicketData>[].obs;
    stringItems = homeLayoutController.stringItems;
    super.onInit();
  }

  Rx<String> noResults = ''.obs;

  //-- Search method --//
  @override
  search({required String? searchString}) {
    ticketsList.value = <TicketData>[].obs;
    isLoading(true);
    DioHelper.getData(
      url: ApiConstants.searchTicketPath(
        itemName: (searchString == null || searchString.isEmpty)
            ? "item"
            : searchString,
      ),
      // get token from public variables
      token: pToken,
      lang: (localeController.languageValue == 'English') ? 'en' : 'ar',
    ).then((value) {
      isLoading(false);
      ticketsModel = TicketsModel.fromJson(value.data);
      ticketsList.value = ticketsModel.data!
          .where((ticket) =>
              ticket.customer! ==
              homeLayoutController.customerInfoModel?.data?.fullName)
          .toList();

      if (ticketsList.isEmpty) {
        noResults('143'.tr);
      }
    }).catchError((error) {
      isLoading(false);
      noResults('143'.tr);
      //log("error occurred =============");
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
  cancelSearch({required TextEditingController controller}) {
    controller.clear();
    cancelView = false;
    update();
  }

  @override
  void refreshCancel({required String searchString}) {
    if (searchString.isEmpty) {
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
