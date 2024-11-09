import 'dart:async';
import 'package:csm_app/core/localization/locale_controller.dart';
import 'package:csm_app/core/values/values.dart';
import 'package:csm_app/data/data_source/remote/api_constants.dart';
import 'package:csm_app/data/models/tickets_model.dart';
import 'package:get/get.dart';
import 'package:pull_to_refresh/pull_to_refresh.dart';
import '../../core/utils/app_routes.dart';
import '../../data/data_source/remote/dio_helper.dart';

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
  List<TicketData> ticketsList = [];
  late Timer timer;
  RefreshController refreshController =
      RefreshController(initialRefresh: false);

  @override
  void onInit() async {
    localeController = Get.find();
    if (gConnection == true) {
      await getOpenTickets();
    }
    super.onInit();
  }

  bool openTicketsLoading = false;

  @override
  Future<List<TicketData>> getOpenTickets() async {
    openTicketsLoading = true;
    await DioHelper.getData(
      url: ApiConstants.myOpenTicketsPath,
      token: pToken,
      lang: (localeController.languageValue == 'English') ? 'en' : 'ar',
    ).then((value) {
      openTicketsLoading = false;
      openTicketsModel = TicketsModel.fromJson(value.data);
      ticketsList = openTicketsModel.data!;
      update();
      // _dataStream.value = openTicketsModel.data!;
    }).catchError((error) {
      openTicketsLoading = false;
      update();
    });
    return ticketsList;
  }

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
  Future<void> onRefresh() async {
    await Future.delayed(const Duration(milliseconds: 1000));
    // if failed,use refreshFailed()
    getOpenTickets();
    update();
    refreshController.refreshCompleted();
  }

  @override
  Future<void> onLoading() async {
    // monitor network fetch
    await Future.delayed(const Duration(milliseconds: 1000));
    // if failed,use loadFailed(),if no data return,use LoadNodata()
    getOpenTickets();
    update();
    refreshController.loadComplete();
  }
}
