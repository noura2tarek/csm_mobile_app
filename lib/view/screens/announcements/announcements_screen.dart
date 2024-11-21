import 'package:conditional_builder_null_safety/conditional_builder_null_safety.dart';
import 'package:csm_app/controllers/announcement/announcement_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:skeletonizer/skeletonizer.dart';
import '../../../data/data_source/static/lists/lists.dart';
import '../../../data/models/announcement_out_model.dart';
import '../../widgets/ann_outage_widgets/custom_card.dart';

class AnnouncementsScreen extends StatelessWidget {
  const AnnouncementsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    Get.put(AnnouncementsControllerImp());
    return Padding(
      padding: const EdgeInsetsDirectional.symmetric(horizontal: 12.0),
      child: GetBuilder<AnnouncementsControllerImp>(
        builder: (controller) {
          List<AnnouncementAndOutData> announcementsList = [];
          if (controller.announcementsList.isNotEmpty &&
              controller.announcementsModel.data != null) {
            announcementsList = controller.announcementsList;
          }
          return RefreshIndicator(
            onRefresh: controller.onRefresh,
            child: ConditionalBuilder(
              condition: announcementsList.isNotEmpty ||
                  controller.announcementsLoading,
              builder: (context) {
                return Skeletonizer(
                  enabled: controller.announcementsLoading,
                  child: ListView.builder(
                    scrollDirection: Axis.vertical,
                    itemCount: controller.announcementsLoading
                        ? dummyAnnOutList.length
                        : announcementsList.length,
                    itemBuilder: (context, index) {
                      var announcement = controller.announcementsLoading
                          ? dummyAnnOutList[index]
                          : announcementsList[index];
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
                  ),
                );
              },
              fallback: (context) {
                return const Center(
                  child: Text(
                    'No announcements yet',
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
