import 'dart:async';
import 'package:csm_app/controllers/home/home_layout_controller.dart';
import 'package:csm_app/core/localization/locale_controller.dart';
import 'package:csm_app/data/data_source/remote/api_constants.dart';
import 'package:csm_app/data/models/tickets_model.dart';
import 'package:get/get.dart';
import 'package:pull_to_refresh/pull_to_refresh.dart';
import '../../core/functions/functions.dart';
import '../../core/utils/app_routes.dart';
import '../../data/data_source/remote/dio_helper.dart';
import '../../data/data_source/static/values/values.dart';

abstract class ApprovalsController extends GetxController {
  // Get Approvals
  getApprovals();

  // Go to Approval details method
  goToApprovalDetails({required String id, required String guiId});

  // On refresh
  Future<void> onRefresh();

  Future<void> onLoading();
}

class ApprovalsControllerImp extends ApprovalsController {
  late LocaleController localeController;
  late RefreshController refreshController;
  late HomeLayoutControllerImp homeLayoutController;

  @override
  void onInit() async {
    localeController = Get.find<LocaleController>();
    refreshController = RefreshController(initialRefresh: false);
    homeLayoutController = Get.find<HomeLayoutControllerImp>();
    bool networkConnection = await checkInternetC();
    if (networkConnection == true &&
        (homeLayoutController.isManagerV == true || isManager)) {
      await getApprovals();
    }
    super.onInit();
  }

  bool approvalsLoading = false;

  //--- Get Approvals method ---//
  late TicketsModel approvalsModel;

  List<TicketData> approvalsList = [];

  @override
  Future<List<TicketData?>>? getApprovals() async {
    approvalsLoading = true;
    update();
    await DioHelper.getData(
      url: ApiConstants.getRequestApprovalsPath,
      token: pToken,
      lang: (localeController.languageValue == 'English') ? 'en' : 'ar',
    ).then((value) {
      approvalsLoading = false;
      approvalsModel = TicketsModel.fromJson(value.data);
      approvalsList = approvalsModel.data!;
      update();
    }).catchError((error) {
      approvalsLoading = false;
      update();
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
    refreshController.refreshCompleted();
  }

  // on loading
  @override
  Future<void> onLoading() async {
    await Future.delayed(const Duration(milliseconds: 1000));
    getApprovals();
    refreshController.loadComplete();
  }
}
