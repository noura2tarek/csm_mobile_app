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
import '../../data/models/questions_and_answers_model.dart';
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
    getApprovalDetails();
    homeLayoutController = Get.find();
    approvalsController = Get.find();
    localeController = Get.find();
    rejectReasonController = TextEditingController();
    super.onInit();
  }

  //-- Get Approval details method --//
  TicketDetailsModel? approvalDetailsModel;
  TicketDetailsData? approvalDetailsData;

  bool isLoading = false;
  // request details //
  @override
  getApprovalDetails() {
    isLoading = true;
    DioHelper.getData(
      url: ApiConstants.getRequestDetailsPath(id: guiId),
      token: pToken,
    ).then((value) {
      isLoading = false;
      approvalDetailsModel = TicketDetailsModel.fromJson(value.data);
      approvalDetailsData = approvalDetailsModel?.data?.first;
      getQuestionsAndAnswersOfRequest();
      update();
    }).catchError((error) {});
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
      ).then((value) {
        questionsAndAnswersModel =
            QuestionsAndAnswersModel.fromJson(value.data);
        questionsAndAnswersList = questionsAndAnswersModel.data ?? [];
        update();
      }).catchError((error) {});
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
      // back to previous route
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
          style: AppStyles.mediumStyle18
              .copyWith(fontSize: 17.0, color: AppColors.black2),
        ),
        titleText: Container(),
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
          style: AppStyles.mediumStyle18
              .copyWith(fontSize: 17.0, color: AppColors.black2),
        ),
        titleText: Container(),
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
