import 'dart:developer';
import 'package:csm_app/controllers/home_layout_controller.dart';
import 'package:csm_app/core/values/values.dart';
import 'package:csm_app/data/data_source/remote/api_constants.dart';
import 'package:csm_app/data/models/open_tickets_model.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../core/functions/functions.dart';
import '../../core/utils/app_colors.dart';
import '../../core/utils/app_styles.dart';
import '../../data/data_source/remote/dio_helper.dart';
import '../../data/models/customer_info_model.dart';

abstract class ApprovalDetailsController extends GetxController {
  // Approval details method
  getApprovalDetails({required String id});
  // Approve & reject methods
  approve();
  reject({required String rejectReason});
}

class ApprovalDetailsControllerImp extends ApprovalDetailsController {
  //late ApprovalDetailsModel openTicketsModel;
  //RxList<TicketData>? approvalsList = <TicketData>[].obs;

  final _dataStream = Rx<List<TicketData>>([]);
  List<TicketData> get approvalsList => _dataStream.value;
  late HomeLayoutControllerImp homeLayoutController;
  CustomerInfoModel? customerInfoModel;
  String requestId = '';
  String guiId = '';

  @override
  void onInit() {
    requestId = Get.arguments['requestId'];
    guiId = Get.arguments['guiId'];
    getApprovalDetails(id: requestId);
    homeLayoutController = Get.find();
    customerInfoModel = homeLayoutController.customerInfoModel;
    super.onInit();
  }
 //-- Get Approval details method --//
  @override
  getApprovalDetails({required String id}) {
    DioHelper.getData(
      url: ApiConstants.getRequestDetailsPath(id: guiId),
      token: pToken,
    ).then((value) {
      // ticketDetailsModel = TicketDetailsModel.fromJson(value.data);
      //_dataStream.value = ticketDetailsModel!.data!.first;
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
    ).then((value) {
      print(value.data);
      // Show snack bar
      // Request Approved Successfully
      Get.snackbar(
        "Success",
        "${value.data['message']}",
        colorText: AppColors.black2,
        backgroundColor: chooseToastColor(ToastStates.SUCCESS),
        snackPosition: SnackPosition.BOTTOM,
        titleText: Text(
          "Success",
          style: AppStyles.boldStyle.copyWith(color: AppColors.black2),
        ),
        messageText: Text(
          "${value.data['message']}",
          style: AppStyles.MediumStyle18.copyWith(
              fontSize: 15.0, color: AppColors.black2),
        ),
      );
      // openTicketsModel = ApprovalDetailsModel.fromJson(value.data);
      // length of tickets list
      //log("length of tickets list  ${openTicketsModel.data!.length}");
      //_dataStream.value = openTicketsModel.data!;
    }).catchError((error) {
      log(error.toString());
    });

  }

  //-- Reject method --//
  @override
  reject({required String rejectReason}) {
    DioHelper.patchData(
      url: ApiConstants.rejectRequestPath(id: requestId),
      data: {
        'rejectReason' : rejectReason,
      },
      token: pToken,
    ).then((value) {
      print(value.data);
      // snack bar - rejected
      Get.snackbar(
        "Success",
        "${value.data['message']}",
        colorText: AppColors.black2,
        backgroundColor: chooseToastColor(ToastStates.SUCCESS),
        snackPosition: SnackPosition.BOTTOM,
        titleText: Text(
          "Success",
          style: AppStyles.boldStyle.copyWith(color: AppColors.black2),
        ),
        messageText: Text(
          "${value.data['message']}",
          style: AppStyles.MediumStyle18.copyWith(
              fontSize: 15.0, color: AppColors.black2),
        ),
      );
      // openTicketsModel = ApprovalDetailsModel.fromJson(value.data);
      // length of tickets list
      //log("length of tickets list  ${openTicketsModel.data!.length}");
      //_dataStream.value = openTicketsModel.data!;
    }).catchError((error) {
      log(error.toString());
    });

  }

}
