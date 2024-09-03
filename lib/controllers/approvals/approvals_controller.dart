import 'dart:async';
import 'dart:developer';
import 'package:csm_app/core/localization/locale_controller.dart';
import 'package:csm_app/core/values/values.dart';
import 'package:csm_app/data/data_source/remote/api_constants.dart';
import 'package:csm_app/data/models/tickets_model.dart';
import 'package:csm_app/view/widgets/approvals/empty_approvals.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:pull_to_refresh/pull_to_refresh.dart';
import '../../core/utils/app_routes.dart';
import '../../data/data_source/remote/dio_helper.dart';

abstract class ApprovalsController extends GetxController {
  // Get Approvals
  getApprovals();
  // Go to Approval details method
  goToApprovalDetails({required String id, required String guiId});
  // On refresh
  Future<void> onRefresh();
  Future<void> onLoading();
  fallbackOfEmptyApprovals();
}

class ApprovalsControllerImp extends ApprovalsController {
  late LocaleController localeController;
  late Timer timer;
  RefreshController refreshController =
      RefreshController(initialRefresh: false);
  @override
  void onInit() async {
    localeController = Get.find();
    await getApprovals()?.then((value) {
      print('approvals finished');
      if(value.isEmpty){
        timer = Timer(const Duration(milliseconds: 1200), () {
          fallbackOfEmptyApprovals();
        });
      }
    });
    super.onInit();
  }

  //--- Get Approvals method ---//
  late TicketsModel approvalsModel;
  //final _dataStream = Rx<List<TicketData>>([]);
  // List<TicketData> get approvalsList => _dataStream.value;
  List<TicketData> approvalsList = [];
  @override
  Future<List<TicketData?>>? getApprovals() async{
    await DioHelper.getData(
      url: ApiConstants.getRequestApprovalsPath,
      token: pToken,
      lang: (localeController.languageValue == 'English') ? 'en' : 'ar',
    ).then((value) {
      // print(value.data);
      approvalsModel = TicketsModel.fromJson(value.data);
      // length of approvals list
      log("length of approvals list is: ${approvalsModel.data!.length}");
      // _dataStream.value = approvalsModel.data!;
      approvalsList = approvalsModel.data!;
      update();
    }).catchError((error) {
      //log(error.toString());
    });
    return approvalsList;
  }

  //--- Go to approval details method ---//
  @override
  goToApprovalDetails({required String id, required String guiId}) {
    // nav to approval details
    Get.toNamed(AppRoutes.approvalDetailsRoute, arguments: {
      'requestId': id,
      'guiId': guiId,
    });
  }

  // on refresh
  @override
  Future<void> onRefresh() async {
    await Future.delayed(const Duration(milliseconds: 1000));
    getApprovals();
    update();
    refreshController.refreshCompleted();
  }
  // on loading
  @override
  Future<void> onLoading() async {
    // monitor network fetch
    await Future.delayed(const Duration(milliseconds: 1000));
    // if failed,use loadFailed(),if no data return,use LoadNodata()
    getApprovals();
    update();
    refreshController.loadComplete();
  }

  // fallback
  Widget fallbackWidget =  SizedBox(
    height: Get.height * 0.19,
    width: 20.0,
  );
  @override
  void fallbackOfEmptyApprovals() {
    fallbackWidget = const EmptyApprovals();
    update();
  }
}
