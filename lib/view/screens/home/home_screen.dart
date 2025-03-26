import 'package:conditional_builder_null_safety/conditional_builder_null_safety.dart';
import 'package:csm_app/controllers/approvals/approvals_controller.dart';
import 'package:csm_app/controllers/assets/assets_controller.dart';
import 'package:csm_app/controllers/contracts/contracts_controller.dart';
import 'package:csm_app/controllers/home/home_controller.dart';
import 'package:csm_app/core/utils/app_images.dart';
import 'package:csm_app/data/models/asset_model.dart';
import 'package:csm_app/data/models/contract_model.dart';
import 'package:csm_app/data/models/tickets_model.dart';
import 'package:csm_app/view/widgets/approvals/empty_approvals.dart';
import 'package:csm_app/view/widgets/assets_contracts_widgets/contracts_list.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:skeletonizer/skeletonizer.dart';
import '../../../controllers/home/home_layout_controller.dart';
import '../../../controllers/open_tickets/open_tickets_controller.dart';
import '../../../data/data_source/static/lists/lists.dart';
import '../../widgets/approvals/approvals_list.dart';
import '../../widgets/assets_contracts_widgets/assets_list.dart';
import '../../widgets/assets_contracts_widgets/empty_assets.dart';
import '../../widgets/assets_contracts_widgets/empty_contracts.dart';
import '../../widgets/container_divider.dart';
import '../../widgets/home/custom_column.dart';
import '../../widgets/home/custom_row.dart';
import '../../widgets/open_tickets/empty_open_tickets.dart';
import '../../widgets/open_tickets/open_tickets_list.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    HomeControllerImp hController = Get.put(HomeControllerImp());
    ApprovalsControllerImp approvalsController =
        Get.find<ApprovalsControllerImp>();
    HomeLayoutControllerImp homeLayoutController =
        Get.find<HomeLayoutControllerImp>();

    return RefreshIndicator(
      onRefresh: hController.onRefresh,
      child: ListView(
        children: [
          /* ----------- Choose create ticket, quick ticket or knowledge. row ---------- */
          Padding(
            padding: const EdgeInsetsDirectional.only(
              start: 21,
              top: 21,
            ),
            child: Row(
              children: [
                CustomColumn(
                  onTab: () {
                    hController.goToChooseTicketType();
                  },
                  imageLink: Assets.imagesRequestIcon,
                  text: '11'.tr,
                ),
                const SizedBox(
                  width: 15.0,
                ),
                CustomColumn(
                  onTab: () {
                    hController.goToQuickTicket();
                  },
                  imageLink: Assets.imagesIncidentIcon,
                  text: '12'.tr,
                ),
                const SizedBox(
                  width: 15.0,
                ),
                CustomColumn(
                  onTab: () {
                    hController.goToKnowledgeBase();
                  },
                  imageLink: Assets.imagesBook,
                  text: '13'.tr,
                ),
              ],
            ),
          ),
          //-- Container divider --//
          const Padding(
            padding: EdgeInsets.symmetric(vertical: 25.0),
            child: ContainerDivider(height: 14.0),
          ),
          /* ------------ My open Tickets & view all Texts ----------- */
          Padding(
            padding: const EdgeInsetsDirectional.symmetric(horizontal: 21.0),
            child: GetBuilder<OpenTicketsControllerImp>(
              builder: (controller) => CustomRow(
                title: '14'.tr,
                onPressed: () {
                  hController.goToMyOpenTickets();
                },
                listLength: controller.ticketsList.length,
              ),
            ),
          ),
          const SizedBox(height: 10.0),
          /* ----------- list view horizontal of my open tickets ---------- */
          Padding(
            padding: const EdgeInsetsDirectional.symmetric(horizontal: 21.0),
            child: GetBuilder<OpenTicketsControllerImp>(
              builder: (controller) {
                List<TicketData> ticketsList = [];
                if (controller.ticketsList.isNotEmpty) {
                  ticketsList = controller.ticketsList;
                }
                return ConditionalBuilder(
                  condition:
                      ticketsList.isNotEmpty || controller.openTicketsLoading,
                  builder: (context) {
                    return Skeletonizer(
                      enabled: controller.openTicketsLoading,
                      child: SizedBox(
                        height: Get.height * 0.19,
                        child: OpenTicketsList(
                          scrollDirection: Axis.horizontal,
                          ticketsList: controller.openTicketsLoading &&
                                  ticketsList.isEmpty
                              ? dummyTicketData
                              : ticketsList,
                          controller: controller,
                        ),
                      ),
                    );
                  },
                  fallback: (context) {
                    return const EmptyOpenTickets();
                  },
                );
              },
            ),
          ),
          //- Container divider -//
          const Padding(
            padding: EdgeInsets.symmetric(vertical: 25.0),
            child: ContainerDivider(height: 14.0),
          ),
          /*------------- My Approvals Section ------------*/
          Obx(
            () => Visibility(
              visible: homeLayoutController.isManagerV.value,
              child: Column(
                children: [
                  /* ---------- My Approvals & view all Texts ------- */
                  Padding(
                    padding:
                        const EdgeInsetsDirectional.symmetric(horizontal: 21.0),
                    child: CustomRow(
                      listLength: approvalsController.approvalsList.length,
                      title: '18'.tr,
                      onPressed: () => hController.goToMyApprovals(),
                    ),
                  ),
                  const SizedBox(height: 10.0),
                  /* ----------- List horizontal of my Approvals ---------- */
                  Padding(
                    padding: const EdgeInsetsDirectional.symmetric(
                      horizontal: 21.0,
                    ),
                    child: ConditionalBuilder(
                      condition: approvalsController.approvalsList.isNotEmpty ||
                          approvalsController.approvalsLoading.value,
                      builder: (context) => SizedBox(
                        height: Get.height * 0.19,
                        child: Skeletonizer(
                          enabled: approvalsController.approvalsLoading.value,
                          child: ApprovalsListD(
                            scrollDirection: Axis.horizontal,
                            approvalsList: approvalsController
                                        .approvalsLoading.value &&
                                    approvalsController.approvalsList.isEmpty
                                ? dummyTicketData
                                : approvalsController.approvalsList,
                            controller: approvalsController,
                          ),
                        ),
                      ),
                      fallback: (context) {
                        return const EmptyApprovals();
                      },
                    ),
                  ),
                  //- Container divider -//
                  const Padding(
                    padding: EdgeInsets.symmetric(vertical: 25.0),
                    child: ContainerDivider(height: 14.0),
                  ),
                ],
              ),
            ),
          ),
          /*--------------- My Assets Section --------------*/
          Padding(
            padding: const EdgeInsetsDirectional.symmetric(horizontal: 21.0),
            child: GetBuilder<AssetsControllerImp>(
              builder: (controller) => CustomRow(
                title: '190'.tr,
                onPressed: () {
                  hController.goToMyAssets();
                },
                listLength: controller.assetsList.length,
              ),
            ),
          ),
          const SizedBox(height: 10.0),
          /* ----------- list view horizontal of my assets ---------- */
          Padding(
            padding: const EdgeInsetsDirectional.symmetric(horizontal: 21.0),
            child: GetBuilder<AssetsControllerImp>(
              builder: (controller) {
                List<AssetData> assetsList = [];
                if (controller.assetsList.isNotEmpty) {
                  assetsList = controller.assetsList;
                }
                return ConditionalBuilder(
                  condition: assetsList.isNotEmpty || controller.assetsLoading,
                  builder: (context) {
                    return Skeletonizer(
                      enabled: controller.assetsLoading,
                      child: SizedBox(
                        height: Get.height * 0.19,
                        //-- Assets list view
                        child: AssetsList(
                          assetsList:
                              controller.assetsLoading && assetsList.isEmpty
                                  ? dummyAssetsList
                                  : assetsList,
                        ),
                      ),
                    );
                  },
                  fallback: (context) {
                    return const EmptyAssets();
                  },
                );
              },
            ),
          ),
          //-- Container divider --//
          const Padding(
            padding: EdgeInsets.symmetric(vertical: 25.0),
            child: ContainerDivider(height: 14.0),
          ),
          /*--------------- My Contracts Section --------------*/
          Padding(
            padding: const EdgeInsetsDirectional.symmetric(horizontal: 21.0),
            child: GetBuilder<ContractsControllerImp>(
              builder: (controller) => CustomRow(
                title: '192'.tr,
                onPressed: () {
                  hController.goToMyContracts();
                },
                listLength: controller.contractsList.length,
              ),
            ),
          ),
          const SizedBox(height: 10.0),
          /* ----------- list view horizontal of my contracts ---------- */
          Padding(
            padding: const EdgeInsetsDirectional.symmetric(horizontal: 21.0),
            child: GetBuilder<ContractsControllerImp>(
              builder: (controller) {
                List<ContractData> contractsList = [];
                if (controller.contractsList.isNotEmpty) {
                  contractsList = controller.contractsList;
                }
                return ConditionalBuilder(
                  condition:
                      contractsList.isNotEmpty || controller.contractsLoading,
                  builder: (context) {
                    return Skeletonizer(
                      enabled: controller.contractsLoading,
                      child: SizedBox(
                        height: Get.height * 0.18,
                        //---- Contracts list view ----//
                        child: ContractsList(
                          contractsList: controller.contractsLoading &&
                                  contractsList.isEmpty
                              ? dummyContractsList
                              : contractsList,
                        ),
                      ),
                    );
                  },
                  fallback: (context) {
                    return const EmptyContracts();
                  },
                );
              },
            ),
          ),
          const SizedBox(
            height: 25.0,
          ),
        ],
      ),
    );
  }
}

/////////////////////////////
