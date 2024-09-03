import 'dart:async';
import 'dart:developer';
import 'package:csm_app/core/localization/locale_controller.dart';
import 'package:csm_app/core/values/values.dart';
import 'package:csm_app/data/data_source/remote/api_constants.dart';
import 'package:csm_app/data/models/tickets_model.dart';
import 'package:csm_app/view/widgets/open_tickets/empty_open_tickets.dart';
import 'package:flutter/material.dart';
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

  // empty tickets widget
  fallbackOfEmptyTickets();
}

class OpenTicketsControllerImp extends OpenTicketsController {
  late TicketsModel openTicketsModel;
  late LocaleController localeController;

  //RxList<TicketData>? ticketsList = <TicketData>[].obs;
  //final _dataStream = Rx<List<TicketData>>([]);
  //List<TicketData> get ticketsList => _dataStream.value;
  List<TicketData> ticketsList = [];
  late Timer timer;
  RefreshController refreshController =
      RefreshController(initialRefresh: false);

  @override
  void onInit() async {
    localeController = Get.find();
    await getOpenTickets().then((value) {
      log('get open tickets finished');
      if (value.isEmpty) {
        timer = Timer(const Duration(milliseconds: 1200), () {
          fallbackOfEmptyTickets();
        });
      }
    });
    super.onInit();
  }

  Widget fallbackWidget = SizedBox(
    height: Get.height * 0.19, //140
    width: 20.0,
  );

  @override
  void fallbackOfEmptyTickets() {
    fallbackWidget = const EmptyOpenTickets();
    update();
  }

  @override
  Future<List<TicketData>> getOpenTickets() async {
    await DioHelper.getData(
      url: ApiConstants.myOpenTicketsPath,
      token: pToken,
      lang: (localeController.languageValue == 'English') ? 'en' : 'ar',
    ).then((value) {
      print(value.data);
      openTicketsModel = TicketsModel.fromJson(value.data);
      // length of tickets list
      log("length of tickets list  ${openTicketsModel.data!.length}");
      ticketsList = openTicketsModel.data!;
      update();
      // _dataStream.value = openTicketsModel.data!;
    }).catchError((error) {
      log("my error is ${error.toString()}");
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
