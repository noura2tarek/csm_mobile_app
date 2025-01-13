import 'package:csm_app/controllers/approvals/approvals_controller.dart';
import 'package:csm_app/core/localization/locale_controller.dart';
import 'package:csm_app/data/data_source/remote/api_constants.dart';
import 'package:csm_app/view/widgets/default_snack_bar.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../core/functions/functions.dart';
import '../../data/data_source/remote/dio_helper.dart';
import '../../data/data_source/static/values/values.dart';
import '../../data/models/questions_and_answers_model.dart';
import '../../data/models/ticket_details_model.dart';
import '../home/home_layout_controller.dart';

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
  late ApprovalsControllerImp approvalsController;
  late LocaleController localeController;
  late List<TextEditingController> controllersList;
  String requestId = '';
  String guiId = '';

  @override
  void onInit() {
    requestId = Get.arguments['requestId'];
    guiId = Get.arguments['guiId'];
    controllersList = [];
    homeLayoutController = Get.find<HomeLayoutControllerImp>();
    approvalsController = Get.find<ApprovalsControllerImp>();
    localeController = Get.find<LocaleController>();
    rejectReasonController = TextEditingController();
    super.onInit();
  }
  @override
  void onReady() {
    getApprovalDetails();
    super.onReady();
  }

  //-- Get Approval details method --//
  TicketDetailsModel? approvalDetailsModel;
  TicketDetailsData? approvalDetailsData;

  bool isLoading = false;

  // request details //
  @override
  getApprovalDetails() {
    isLoading = true;
    update();
    DioHelper.getData(
      url: ApiConstants.getRequestDetailsPath(id: guiId),
      token: pToken,
      lang: (localeController.languageValue == 'English') ? 'en' : 'ar',
    ).then((value) {
      approvalDetailsModel = TicketDetailsModel.fromJson(value.data);
      approvalDetailsData = approvalDetailsModel?.data?.first;
      getQuestionsAndAnswersOfRequest();
    }).catchError((error) {
      isLoading = false;
      update();
    });
  }

  //-- Get questions and answers of item request method --//

  late QuestionsAndAnswersModel questionsAndAnswersModel;
  List<QuestionDetailsData>? questionsAndAnswersList;

  getQuestionsAndAnswersOfRequest() {
    var itemId = approvalDetailsData!.digitalItemId ?? '';
    if (itemId.isNotEmpty) {
      DioHelper.getData(
        url: ApiConstants.getItemQuestionsAndAnswersPath(itemId: itemId),
        token: pToken,
        lang: (localeController.languageValue == 'English') ? 'en' : 'ar',
      ).then((value) {
        isLoading = false;
        questionsAndAnswersModel =
            QuestionsAndAnswersModel.fromJson(value.data);
        questionsAndAnswersList = questionsAndAnswersModel.data ?? [];
        update();
      }).catchError((error) {
        isLoading = false;
        update();
      });
    }
  }

  //-- Approve method --//
  @override
  approve() {
    DioHelper.patchData(
      url: ApiConstants.approveRequestPath(id: requestId),
      token: pToken,
      lang: (localeController.languageValue == 'English') ? 'en' : 'ar',
    ).then((value) {
      // Back to previous route
      Get.back();
      // Show snack bar
      // Request Approved Successfully
      defaultSnackBar(
        message: '${value.data['message']}',
        color: chooseToastColor(ToastStates.SUCCESS),
      );
      // call get approvals again
      approvalsController.getApprovals();
      update();
    }).catchError((error) {});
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
      // go back to previous route
      Get.back();
      // Snack bar - rejected successfully
      defaultSnackBar(
        message: '${value.data['message']}',
        color: chooseToastColor(ToastStates.SUCCESS),
      );
      // call get approvals again
      approvalsController.getApprovals();
      update();
    }).catchError((error) {});
  }

  @override
  Future<void> onRefresh() async {
    await Future.delayed(const Duration(milliseconds: 1000));
    getApprovalDetails();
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
