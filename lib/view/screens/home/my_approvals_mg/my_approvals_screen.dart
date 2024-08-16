import 'package:conditional_builder_null_safety/conditional_builder_null_safety.dart';
import 'package:csm_app/controllers/approvals/approvals_controller.dart';
import 'package:csm_app/view/widgets/approvals/empty_approvals.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../../data/models/open_tickets_model.dart';
import '../../../widgets/create_ticket/ticket_container.dart';
import '../../../widgets/custom_appBar.dart';

class MyApprovalsScreen extends StatelessWidget {
  const MyApprovalsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    ApprovalsControllerImp approvalsController = Get.find();
    return Scaffold(
      appBar: CustomAppBar(
        title: '18'.tr,
      ),
      body: RefreshIndicator(
        onRefresh: approvalsController.onRefresh,
        child: Padding(
          padding: const EdgeInsetsDirectional.symmetric(
              horizontal: 10.0, vertical: 10.0),
          /*--------- List of Approvals --------*/
          child: GetBuilder<ApprovalsControllerImp>(
            builder: (controller) {
              List<TicketData>? approvalsList;
              approvalsList = controller.approvalsList;
              return ConditionalBuilder(
                  condition: approvalsList.isNotEmpty,
                  builder: (context) => ListView.builder(
                        scrollDirection: Axis.vertical,
                        itemBuilder: (context, index) {
                          return TicketContainer(
                            // pending approval
                            createdFrom: approvalsList?[index].createdFrom,
                            status: approvalsList?[index].status,
                            description: approvalsList?[index].description,
                            guiId: approvalsList?[index].guiId,
                            openedDate: approvalsList?[index].openedDate,
                            beforeDate: '17'.tr,
                            widthStatusContainer: 84.0,
                            onTab: () {
                              // go to Approval details
                              controller.goToApprovalDetails(
                                  guiId: approvalsList![index].guiId!,
                                  id: approvalsList[index].id!);
                            },
                          );
                        },
                        itemCount: approvalsList?.length,
                      ),
                  fallback: (context) {
                    // Widget content = Container();
                    // Future.delayed(const Duration(milliseconds: 1600), () {
                    //   content = const EmptyApprovals();
                    //   controller.updatec();
                    // });
                    return const EmptyApprovals();
                  });
            },
          ),
        ),
      ),
    );
  }
}
