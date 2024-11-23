import 'package:conditional_builder_null_safety/conditional_builder_null_safety.dart';
import 'package:csm_app/controllers/outage/outage_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:skeletonizer/skeletonizer.dart';
import '../../../core/utils/app_colors.dart';
import '../../../data/data_source/static/lists/lists.dart';
import '../../../data/models/announcement_out_model.dart';
import '../../widgets/ann_outage_widgets/outages/outage_container.dart';
import '../../widgets/ann_outage_widgets/outages/outage_card.dart';

class OutagesScreen extends StatelessWidget {
  const OutagesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    Get.put(OutagesControllerImp());
    return Padding(
      padding: const EdgeInsetsDirectional.symmetric(horizontal: 12.0),
      child: GetBuilder<OutagesControllerImp>(
        builder: (controller) {
          List<AnnouncementAndOutData> outagesList = [];
          if (controller.outagesList.isNotEmpty &&
              controller.outagesModel.data != null) {
            outagesList = controller.outagesList;
          }

          return RefreshIndicator(
            onRefresh: controller.onRefresh,
            child: ConditionalBuilder(
              condition: outagesList.isNotEmpty || controller.outageLoading,
              builder: (context) {
                return Skeletonizer(
                  enabled: controller.outageLoading,
                  child: ListView.builder(
                    scrollDirection: Axis.vertical,
                    itemCount: controller.outageLoading
                        ? dummyAnnOutList.length
                        : outagesList.length,
                    itemBuilder: (context, index) {
                      var outage = controller.outageLoading
                          ? dummyAnnOutList[index]
                          : outagesList[index];
                      return OutageCard(
                        topPadding: (index == 0) ? 12.0 : 0.0,
                        onTab: () {
                          // go to Outage details
                          controller.goToOutageDetails(
                            guiId: outage.guiId ?? "",
                            id: outage.id ?? "",
                          );
                        },
                        outageModel: outage,
                      );
                    },
                  ),
                );
              },
              fallback: (context) {
                return Padding(
                  padding: const EdgeInsetsDirectional.only(top: 12.0),
                  child: OutageContainer(
                    firstColor: AppColors.approveColor,
                    secondColor: AppColors.noOutageColor,
                    text: '173'.tr,
                  ),
                );
              },
            ),
          );
        },
      ),
    );
  }
}
