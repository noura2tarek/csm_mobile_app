import 'package:csm_app/controllers/announcement/announcement_det_controller.dart';
import 'package:csm_app/data/data_source/static/lists/lists.dart';
import 'package:csm_app/data/models/announcement_out_model.dart';
import 'package:csm_app/view/widgets/custom_appbar.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:skeletonizer/skeletonizer.dart';
import '../../../data/models/attachment_model.dart';
import '../../widgets/custom_body_list.dart';

class AnnouncementDetailsScreen extends StatelessWidget {
  const AnnouncementDetailsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const CustomAppBar(title: 'Announcement Info'),
      body: GetBuilder<AnnouncementDetailsControllerImp>(
        builder: (controller) {
          AnnouncementAndOutData? announcementDetailsData;
          List<AttachmentData> attachments = [];
          if (controller.attachmentList.isNotEmpty) {
            attachments = controller.attachmentList;
          }

          if (controller.announcementsDetailsData != null) {
            announcementDetailsData = controller.announcementsDetailsData;
          } else {
            announcementDetailsData = dummyAnnOutage;
          }
          return RefreshIndicator(
            onRefresh: controller.onRefresh,
            child: Skeletonizer(
              enabled: controller.isLoading,
              child: ListView(
                children: [
                  CustomBodyList(
                    isAnnouncement: true,
                    guiId: announcementDetailsData?.guiId ?? "",
                    isKnowledge: false,
                    firstTitle: 'Summary',
                    firstValue: announcementDetailsData?.summary ?? "",
                    secondTitle: 'Description',
                    secondValue: announcementDetailsData?.description ?? "",
                    isOutage: false,
                    attachments: attachments,
                    id: announcementDetailsData?.id ?? "",
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
