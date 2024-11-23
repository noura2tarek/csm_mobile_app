import 'package:csm_app/controllers/outage/outage_det_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:skeletonizer/skeletonizer.dart';
import '../../../data/data_source/static/lists/lists.dart';
import '../../../data/models/announcement_out_model.dart';
import '../../../data/models/attachment_model.dart';
import '../../widgets/custom_appbar.dart';
import '../../widgets/custom_body_list.dart';

class OutageDetailsScreen extends StatelessWidget {
  const OutageDetailsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBar(title: '177'.tr),
      body: GetBuilder<OutageDetailsControllerImp>(
        builder: (controller) {
          AnnouncementAndOutData? outageDetailsData;
          List<AttachmentData> attachments = [];
          if (controller.outageDetailsData != null) {
            outageDetailsData = controller.outageDetailsData;
            attachments = controller.attachmentList ?? [];
          } else {
            outageDetailsData = dummyAnnOutage;
          }
          return RefreshIndicator(
            onRefresh: controller.onRefresh,
            child: Skeletonizer(
              enabled: controller.isLoading,
              child: ListView(
                children: [
                  CustomBodyList(
                    isKnowledge: false,
                    firstTitle: '151'.tr,
                    firstValue: outageDetailsData?.summary ?? "",
                    secondTitle: '34'.tr,
                    secondValue: outageDetailsData?.description ?? "",
                    isOutage: true,
                    thirdTitle: '176'.tr,
                    thirdValue: outageDetailsData?.serviceName ?? "",
                    attachments: attachments,
                    id: outageDetailsData?.id ?? "",
                    guiId: outageDetailsData?.guiId ?? "",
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
