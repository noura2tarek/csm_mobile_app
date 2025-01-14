import 'package:conditional_builder_null_safety/conditional_builder_null_safety.dart';
import 'package:csm_app/controllers/approvals/approvals_controller.dart';
import 'package:csm_app/core/utils/app_strings_en.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:pull_to_refresh/pull_to_refresh.dart' as refresh;
import 'package:skeletonizer/skeletonizer.dart';
import '../../../../data/data_source/static/lists/lists.dart';
import '../../../../data/models/tickets_model.dart';
import '../../../widgets/approvals/empty_approvals.dart';
import '../../../widgets/create_ticket/ticket_container.dart';
import '../../../widgets/custom_appbar.dart';

class MyApprovalsScreen extends StatelessWidget {
  const MyApprovalsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    ApprovalsControllerImp approvalsController =
        Get.find<ApprovalsControllerImp>();
    return Scaffold(
      appBar: CustomAppBar(
        title: '18'.tr,
      ),
      body: refresh.SmartRefresher(
        enablePullUp: false,
        enablePullDown: true,
        footer: refresh.CustomFooter(
          builder: (BuildContext context, refresh.LoadStatus? mode) {
            Widget body;
            if (mode == refresh.LoadStatus.idle) {
              body = const Text(AppStringsEn.pullUpLoad);
            } else if (mode == refresh.LoadStatus.loading) {
              body = const CupertinoActivityIndicator();
            } else if (mode == refresh.LoadStatus.failed) {
              body = const Text(AppStringsEn.loadFailed);
            } else if (mode == refresh.LoadStatus.canLoading) {
              body = const Text(AppStringsEn.releaseToLoadMore);
            } else {
              body = const Text(AppStringsEn.noMoreData);
            }
            return SizedBox(
              height: 55.0,
              child: Center(child: body),
            );
          },
        ),
        controller: approvalsController.refreshController,
        onRefresh: approvalsController.onRefresh,
        onLoading: approvalsController.onLoading,
        child: Padding(
          padding: const EdgeInsetsDirectional.all(10.0),
          child: GetBuilder<ApprovalsControllerImp>(
            builder: (controller) {
              List<TicketData> approvalsList = [];
              approvalsList = approvalsController.approvalsList;
              return ConditionalBuilder(
                  condition: approvalsList.isNotEmpty ||
                      approvalsController.approvalsLoading.value,
                  builder: (context) => RefreshIndicator(
                        onRefresh: approvalsController.onRefresh,
                        child: Skeletonizer(
                          enabled: approvalsController.approvalsLoading.value,
                          child: ApprovalsListD(
                            approvalsList:
                                approvalsController.approvalsLoading.value &&
                                        approvalsList.isEmpty
                                    ? dummyTicketData
                                    : approvalsList,
                            controller: approvalsController,
                          ),
                        ),
                      ),
                  fallback: (context) {
                    return const EmptyApprovals();
                  });
            },
          ),
        ),
      ),
    );
  }
}

////////////////////////////////////////////////////
/*------------ Approvals list widget ------------*/
class ApprovalsListD extends StatelessWidget {
  const ApprovalsListD({
    super.key,
    required this.approvalsList,
    required this.controller,
  });

  final List<TicketData>? approvalsList;
  final ApprovalsControllerImp controller;

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      scrollDirection: Axis.vertical,
      itemBuilder: (context, index) {
        return TicketContainer(
          ticketType: approvalsList?[index].ticketType,
          digitalItemName: approvalsList?[index].digitalCatalogItem,
          createdFrom: approvalsList?[index].createdFrom,
          status: approvalsList?[index].status,
          description: approvalsList?[index].description,
          summary: approvalsList?[index].summary,
          guiId: approvalsList?[index].guiId,
          openedDate: approvalsList?[index].openedDate,
          beforeDate: '17'.tr,
          onTab: () {
            // go to Approval details
            controller.goToApprovalDetails(
                guiId: approvalsList![index].guiId!,
                id: approvalsList![index].id!);
          },
        );
      },
      itemCount: approvalsList?.length,
    );
  }
}
