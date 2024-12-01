import 'package:conditional_builder_null_safety/conditional_builder_null_safety.dart';
import 'package:csm_app/controllers/announcement/announcement_controller.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:skeletonizer/skeletonizer.dart';
import '../../../core/utils/app_strings_en.dart';
import '../../../data/data_source/static/lists/lists.dart';
import '../../../data/models/announcement_out_model.dart';
import '../../widgets/ann_outage_widgets/custom_card.dart';
import 'package:pull_to_refresh/pull_to_refresh.dart' as refresh;

class AnnouncementsScreen extends StatelessWidget {
  const AnnouncementsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    AnnouncementsControllerImp announcementsController =
        Get.put(AnnouncementsControllerImp(), permanent: false);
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
      controller: announcementsController.refreshController,
      onRefresh: announcementsController.onRefresh,
      onLoading: announcementsController.onLoading,
      child: Padding(
        padding: const EdgeInsetsDirectional.symmetric(horizontal: 12.0),
        child: GetBuilder<AnnouncementsControllerImp>(
          builder: (controller) {
            List<AnnouncementAndOutData> announcementsList = [];
            if (controller.announcementsList.isNotEmpty &&
                controller.announcementsModel.data != null) {
              announcementsList = controller.announcementsList;
            }
            return ConditionalBuilder(
              condition: announcementsList.isNotEmpty ||
                  controller.announcementsLoading,
              builder: (context) {
                return Skeletonizer(
                  enabled: controller.announcementsLoading,
                  child: RefreshIndicator(
                    onRefresh: controller.onRefresh,
                    child: AnnouncementListWidget(
                      announcementsList: controller.announcementsLoading &&
                              announcementsList.isEmpty
                          ? dummyAnnOutList
                          : announcementsList,
                      controller: controller,
                    ),
                  ),
                );
              },
              fallback: (context) {
                return Center(
                  child: Text(
                    '171'.tr,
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

/*------------ Announcement list widget ------------*/

class AnnouncementListWidget extends StatelessWidget {
  const AnnouncementListWidget({
    super.key,
    required this.announcementsList,
    required this.controller,
  });

  final List<AnnouncementAndOutData> announcementsList;
  final AnnouncementsControllerImp controller;

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      scrollDirection: Axis.vertical,
      itemCount: announcementsList.length,
      itemBuilder: (context, index) {
        var announcement = announcementsList[index];
        return CustomCard(
          topPadding: (index == 0) ? 12.0 : 0.0,
          onTab: () {
            // go to Announcement details
            controller.goToAnnouncementDetails(
              guiId: announcement.guiId ?? "",
              id: announcement.id ?? "",
            );
          },
          summary: announcement.summary,
          subTitle: announcement.description,
          date: announcement.createdFrom,
        );
      },
    );
  }
}
