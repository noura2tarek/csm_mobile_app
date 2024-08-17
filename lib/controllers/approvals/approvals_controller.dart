import 'dart:async';
import 'dart:developer';
import 'package:csm_app/core/localization/locale_controller.dart';
import 'package:csm_app/core/values/values.dart';
import 'package:csm_app/data/data_source/remote/api_constants.dart';
import 'package:csm_app/data/models/open_tickets_model.dart';
import 'package:csm_app/view/widgets/approvals/empty_approvals.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../core/utils/app_routes.dart';
import '../../data/data_source/remote/dio_helper.dart';

abstract class ApprovalsController extends GetxController {
  // Get Approvals
  getApprovals();
  // Go to Approval details method
  goToApprovalDetails({required String id, required String guiId});
  // On refresh
  Future<void> onRefresh();
  fallbackOfEmptyApprovals();
}

class ApprovalsControllerImp extends ApprovalsController {
  late LocaleController localeController;
  @override
  void onInit() {
    localeController = Get.find();
    getApprovals();
    super.onInit();
  }

  //--- Get Approvals method ---//
  late TicketsModel approvalsModel;
  //final _dataStream = Rx<List<TicketData>>([]);
  // List<TicketData> get approvalsList => _dataStream.value;
  List<TicketData> approvalsList = [];
  @override
  getApprovals() {
    DioHelper.getData(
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
      log(error.toString());
    });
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

  @override
  Future<void> onRefresh() async {
    await Future.delayed(const Duration(milliseconds: 1000));
    getApprovals();
    update();
  }

  // fallback
  Timer? _timer;
  Widget fallbackWidget = const EmptyApprovals();
  @override
  void fallbackOfEmptyApprovals() {
    _timer = Timer(const Duration(milliseconds: 800), () {
      fallbackWidget = const EmptyApprovals();
      update();
      _timer = Timer(const Duration(seconds: 1), () {
        update();
      });
    });
    // Widget content = const SizedBox(
    //   height: 20.0,
    //   width: 20.0,
    // );
    // Future.delayed(const Duration(seconds: 1), () {
    //   content = const EmptyOpenTickets();
    //   update();
    // });
  }
}
