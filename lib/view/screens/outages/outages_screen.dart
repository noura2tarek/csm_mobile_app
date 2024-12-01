import 'package:conditional_builder_null_safety/conditional_builder_null_safety.dart';
import 'package:csm_app/controllers/outage/outage_controller.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:skeletonizer/skeletonizer.dart';
import '../../../core/utils/app_colors.dart';
import '../../../core/utils/app_strings_en.dart';
import '../../../data/data_source/static/lists/lists.dart';
import '../../../data/models/announcement_out_model.dart';
import '../../widgets/ann_outage_widgets/outages/outage_container.dart';
import '../../widgets/ann_outage_widgets/outages/outage_card.dart';
import 'package:pull_to_refresh/pull_to_refresh.dart' as refresh;

class OutagesScreen extends StatelessWidget {
  const OutagesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    OutagesControllerImp outageController =
        Get.put(OutagesControllerImp(), permanent: false);
    return refresh.SmartRefresher(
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
      controller: outageController.refreshController,
      onRefresh: outageController.onRefresh,
      onLoading: outageController.onLoading,
      child: Padding(
        padding: const EdgeInsetsDirectional.symmetric(horizontal: 12.0),
        child: GetBuilder<OutagesControllerImp>(
          builder: (controller) {
            List<AnnouncementAndOutData> outagesList = [];
            if (controller.outagesList.isNotEmpty &&
                controller.outagesModel.data != null) {
              outagesList = controller.outagesList;
            }
            return ConditionalBuilder(
              condition: outagesList.isNotEmpty || controller.outageLoading,
              builder: (context) {
                return Skeletonizer(
                  enabled: controller.outageLoading,
                  child: RefreshIndicator(
                    onRefresh: controller.onRefresh,
                    child: OutagesListWidget(
                      outagesList:
                          controller.outageLoading && outagesList.isEmpty
                              ? dummyAnnOutList
                              : outagesList,
                      controller: controller,
                    ),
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
            );
          },
        ),
      ),
    );
  }
}

/*------------ Outages list widget ------------*/

class OutagesListWidget extends StatelessWidget {
  const OutagesListWidget({
    super.key,
    required this.outagesList,
    required this.controller,
  });

  final List<AnnouncementAndOutData> outagesList;
  final OutagesControllerImp controller;

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      scrollDirection: Axis.vertical,
      itemCount: outagesList.length,
      itemBuilder: (context, index) {
        var outage = outagesList[index];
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
    );
  }
}
