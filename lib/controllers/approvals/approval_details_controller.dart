import 'dart:developer';
import 'package:csm_app/controllers/approvals/approvals_controller.dart';
import 'package:csm_app/controllers/home_layout_controller.dart';
import 'package:csm_app/core/localization/locale_controller.dart';
import 'package:csm_app/core/values/values.dart';
import 'package:csm_app/data/data_source/remote/api_constants.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../core/functions/functions.dart';
import '../../core/utils/app_colors.dart';
import '../../core/utils/app_styles.dart';
import '../../data/data_source/remote/dio_helper.dart';
import '../../data/models/customer_info_model.dart';
import '../../data/models/ticket_details_model.dart';

abstract class ApprovalDetailsController extends GetxController {
  // Approval details method
  getApprovalDetails();

  // Approve & reject methods
  approve();
  reject({required String rejectReason});
  // on refresh
  Future<void> onRefresh();
}

class ApprovalDetailsControllerImp extends ApprovalDetailsController {
  late HomeLayoutControllerImp homeLayoutController;
  late TextEditingController rejectReasonController;
  late CustomerInfoModel customerInfoModel;
  late ApprovalsControllerImp approvalsController;
  late LocaleController localeController;
  String requestId = '';
  String guiId = '';

  @override
  void onInit() {
    requestId = Get.arguments['requestId'];
    guiId = Get.arguments['guiId'];
    getApprovalDetails();
    homeLayoutController = Get.find();
    customerInfoModel = homeLayoutController.customerInfoModel!;
    approvalsController = Get.find();
    localeController = Get.find();
    rejectReasonController = TextEditingController();
    super.onInit();
  }

  //-- Get Approval details method --//
  TicketDetailsModel? approvalDetailsModel;
  //final _approvalDataStream = Rx<TicketDetailsData>(TicketDetailsData());
  // TicketDetailsData? get approvalDetailsData => _approvalDataStream.value;
  TicketDetailsData? approvalDetailsData;
  @override
  getApprovalDetails() {
    DioHelper.getData(
      url: ApiConstants.getRequestDetailsPath(id: guiId),
      token: pToken,
    ).then((value) {
      approvalDetailsModel = TicketDetailsModel.fromJson(value.data);
      approvalDetailsData = approvalDetailsModel!.data!.first;
      //_approvalDataStream.value = approvalDetailsModel!.data!.first;
      update();
    }).catchError((error) {
      log(error.toString());
    });
  }

  //-- Approve method --//
  @override
  approve() {
    DioHelper.patchData(
      url: ApiConstants.approveRequestPath(id: requestId),
      token: pToken,
      lang: (localeController.languageValue == 'English') ? 'en' : 'ar',
    ).then((value) {
      // back to previuos route
      Get.back();
      // Show snack bar
      // Request Approved Successfully
      Get.snackbar(
        "",
        "${value.data['message']}",
        colorText: AppColors.black2,
        backgroundColor: chooseToastColor(ToastStates.SUCCESS),
        snackPosition: SnackPosition.BOTTOM,
        messageText: Text(
          "${value.data['message']}",
          style: AppStyles.MediumStyle18.copyWith(
              fontSize: 17.0, color: AppColors.black2),
        ),
        titleText: Container(),
      );
      // call get approval details again
      //getApprovalDetails(id: guiId);
      // call get approvals again
      approvalsController.getApprovals();
      update();
    }).catchError((error) {
      log(error.toString());
    });
  }

  //-- Reject method --//
  @override
  reject({required String rejectReason}) {
    Get.back(); // close the dialog
    DioHelper.patchData(
      url: ApiConstants.rejectRequestPath(id: requestId),
      data: {
        'rejectReason': rejectReason,
      },
      token: pToken,
      lang: (localeController.languageValue == 'English') ? 'en' : 'ar',
    ).then((value) {
      Get.back(); // go back to previous route
      // snack bar - rejected
      Get.snackbar(
        "",
        "${value.data['message']}",
        colorText: AppColors.black2,
        backgroundColor: chooseToastColor(ToastStates.SUCCESS),
        snackPosition: SnackPosition.BOTTOM,
        messageText: Text(
          "${value.data['message']}",
          style: AppStyles.MediumStyle18.copyWith(
              fontSize: 17.0, color: AppColors.black2),
        ),
        titleText: Container(),
      );
      // call get approval details again
      //getApprovalDetails(id: guiId);
      // call get approvals again
      approvalsController.getApprovals();
      update();
    }).catchError((error) {
      log(error.toString());
    });
  }

  @override
  Future<void> onRefresh() async {
    await Future.delayed(const Duration(milliseconds: 1000));
    getApprovalDetails();
    update();
  }

  @override
  void dispose() {
    rejectReasonController.dispose();
    requestId = '';
    guiId = '';
    super.dispose();
  }

  @override
  void onClose() {
    requestId = '';
    guiId = '';
    super.onClose();
  }
}
