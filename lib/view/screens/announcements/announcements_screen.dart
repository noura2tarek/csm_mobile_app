import 'package:conditional_builder_null_safety/conditional_builder_null_safety.dart';
import 'package:csm_app/controllers/announcement/announcement_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:skeletonizer/skeletonizer.dart';
import '../../../data/data_source/static/lists/lists.dart';
import '../../../data/models/announcement_and_out_model.dart';
import '../../widgets/custom_card.dart';

class AnnouncementsScreen extends StatelessWidget {
  const AnnouncementsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    Get.put(AnnouncementsControllerImp());
    return Padding(
      padding: const EdgeInsetsDirectional.symmetric(
        horizontal: 10.0,
        vertical: 10.0,
      ),
      child: GetBuilder<AnnouncementsControllerImp>(
        builder: (controller) {
          List<AnnouncementAndOutData> announcementsList = [];
          if (controller.announcementsList.isNotEmpty) {
            announcementsList = controller.announcementsList;
          } else {
            announcementsList = dummyAnnOutList;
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
                    itemCount: announcementsList.length,
                    itemBuilder: (context, index) {
                      var announcement = announcementsList[index];
                      return CustomCard(
                        onTab: () {
                          // go to Announcement details
                        },
                        isAnnouncement: true,
                        summary: announcement.summary,
                        subTitle: announcement.description,
                        date: announcement.createdAt,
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

// Card(
//             margin: const EdgeInsetsDirectional.only(bottom: 10.0),
//             color: AppColors.lightWhite,
//             child: Padding(
//               padding: const EdgeInsetsDirectional.all(15.0),
//               child: RichText(
//                 text: TextSpan(
//                   children: <TextSpan>[
//                     TextSpan(
//                         text: '73'.tr,
//                         style: Theme.of(context).textTheme.bodyMedium!.copyWith(fontWeight: FontWeight.bold, fontSize: 16.0),
//                     ),
//                      TextSpan(
//                       text: '\nSummary, Description',
//                       style: Theme.of(context).textTheme.bodyMedium!.copyWith(fontSize: 16.0)),
//                   ],
//                 ),
//               ),
//             ),
//           );
