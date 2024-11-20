import 'package:csm_app/controllers/outage/outage_det_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:skeletonizer/skeletonizer.dart';
import '../../../data/data_source/static/lists/lists.dart';
import '../../../data/models/announcement_out_model.dart';
import '../../widgets/custom_appbar.dart';
import '../../widgets/custom_body_list.dart';

class OutageDetailsScreen extends StatelessWidget {
  const OutageDetailsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const CustomAppBar(title: 'Outage Info'),
      body: GetBuilder<OutageDetailsControllerImp>(
        builder: (controller) {
          AnnouncementAndOutData? outageDetailsData;
          if (controller.outageDetailsData != null) {
            outageDetailsData = controller.outageDetailsData;
          } else {
            outageDetailsData = dummyAnnOutage;
          }
          return RefreshIndicator(
            onRefresh: controller.onRefresh,
            child: Skeletonizer(
              enabled: controller.isLoading,
              child: CustomBodyList(
                isKnowledge: false,
                firstTitle: 'Summary',
                firstValue: outageDetailsData?.summary ?? "",
                secondTitle: 'Description',
                secondValue: outageDetailsData?.description ?? "",
                isOutage: true,
                thirdTitle: 'Service',
                thirdValue: outageDetailsData?.serviceName ?? "",
                url: '',
                attachments: controller.attachmentList,
              ),
            ),
          );
        },
      ),
    );
  }
}
