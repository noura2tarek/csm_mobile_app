import 'dart:async';
import 'package:csm_app/core/localization/locale_controller.dart';
import 'package:csm_app/data/data_source/remote/api_constants.dart';
import 'package:csm_app/data/models/tickets_model.dart';
import 'package:get/get.dart';
import 'package:pull_to_refresh/pull_to_refresh.dart';
import '../../core/functions/functions.dart';
import '../../core/utils/app_routes.dart';
import '../../data/data_source/remote/dio_helper.dart';
import '../../data/data_source/static/values/values.dart';

abstract class OpenTicketsController extends GetxController {
  getOpenTickets();

  // On refresh
  Future<void> onRefresh();

  // on loading
  Future<void> onLoading();

  goToTicketDetails({
    required String guiId,
    required String ticketType,
    required String? id,
  });
}

class OpenTicketsControllerImp extends OpenTicketsController {
  late TicketsModel openTicketsModel;
  late LocaleController localeController;
  RxList<TicketData> ticketsList = <TicketData>[].obs;
  late RefreshController refreshController;
 @override
  void onInit() {
   localeController = Get.find<LocaleController>();
   refreshController = RefreshController(initialRefresh: false);
    super.onInit();
  }
  @override
  void onReady() async {
    bool networkConnection = await checkInternetC();
    if (networkConnection == true) {
      getOpenTickets();
    }
    super.onReady();
  }

  Rx<bool> openTicketsLoading = false.obs;

  @override
  getOpenTickets() {
    openTicketsLoading(true);
    update();
    DioHelper.getData(
      url: ApiConstants.myOpenTicketsPath,
      token: pToken,
      lang: (localeController.languageValue == 'English') ? 'en' : 'ar',
    ).then((value) {
      openTicketsLoading(false);
      openTicketsModel = TicketsModel.fromJson(value.data);
      ticketsList.value = openTicketsModel.data!;
      update();
    }).catchError((error) {
      openTicketsLoading(false);
      update();
    });
  }

  @override
  goToTicketDetails(
      {required String? guiId,
      required String? ticketType,
      required String? id}) {
    // nav to ticket details screen
    Get.toNamed(AppRoutes.ticketDetailsRoute, arguments: {
      'guiId': guiId,
      'id': id,
      'ticketType': ticketType,
    });
  }

  @override
  Future<void> onRefresh() async {
    await Future.delayed(const Duration(milliseconds: 1000));
    getOpenTickets();
    refreshController.refreshCompleted();
  }

  @override
  Future<void> onLoading() async {
    await Future.delayed(const Duration(milliseconds: 1000));
    getOpenTickets();
    refreshController.loadComplete();
  }
}
