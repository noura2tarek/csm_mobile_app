import 'dart:developer';
import 'package:csm_app/core/values/values.dart';
import 'package:csm_app/data/data_source/remote/api_constants.dart';
import 'package:csm_app/data/models/open_tickets_model.dart';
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
}

class ApprovalsControllerImp extends ApprovalsController {
  @override
  void onInit() {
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
}
