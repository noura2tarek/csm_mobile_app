import 'package:csm_app/view/widgets/create_ticket/ticket_column.dart';
import 'package:csm_app/view/widgets/custom_appBar.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../../core/utils/app_colors.dart';
import '../../../../core/utils/app_images.dart';
import '../../../../core/utils/app_routes.dart';
import '../../../../core/utils/app_strings_en.dart';
import '../../../widgets/myDivider.dart';
import '../../../widgets/quick_ticket/file_row.dart';
import '../../../widgets/ticket_details/details_custom_row.dart';

class RequestDetailsScreen extends StatelessWidget {
  const RequestDetailsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      /*----------- App Bar ----------*/
      appBar: CustomAppBar(
        title: '21'.tr, // make it dynamic (ticket title)
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            /*----------- Ticket Details column ----------*/
            Padding(
              padding: const EdgeInsetsDirectional.all(23.0),
              child: TicketColumn(
                ticketId: AppStringsEn.randomId,
                // arabic same as english
                ticketStatus: '16'.tr,
                title: '21'.tr,
                date: AppStringsEn.randomDate,
                // arabic same as english
                beforeDate: '18'.tr,
                widthStatusContainer: 84.0,
              ),
            ),
            const MyDivider(),
            /*----------- First Row details ----------*/
            Padding(
              padding: const EdgeInsetsDirectional.all(23.0),
              child: DetailsCustomRow(
                text1: '44'.tr,
                text2: '45'.tr,
                text3: '46'.tr,
                text4: '47'.tr,
                text5: '48'.tr,
                text6: '30'.tr,
                text7: '49'.tr,
                text8: AppStringsEn.randomDate,
              ),
            ),
            const MyDivider(),
            /*----------- Second Row (Assignee) details ----------*/
            Padding(
              padding: const EdgeInsetsDirectional.all(23.0),
              child: DetailsCustomRow(
                text1: '50'.tr,
                text2: '51'.tr,
                text3: '52'.tr,
                text4: '53'.tr,
                text5: '54'.tr,
                text6: AppStringsEn.gamalUser,
                // arabic same as english
                text7: AppStringsEn.userPhone,
                // arabic same as english
                text8: AppStringsEn.userEmail, // arabic same as english
              ),
            ),
            SizedBox(
              height: 8.0,
              child: Container(
                color: AppColors.lightWhite,
              ),
            ),
            /*-------------- Add note Button -------------*/
            Padding(
              padding: const EdgeInsetsDirectional.all(13.0),
              child: InkWell(
                onTap: () {
                  // nav to add note screen
                  Get.toNamed(AppRoutes.addNoteRoute);
                },
                child: Padding(
                  padding: const EdgeInsetsDirectional.all(10.0),
                  child: Row(
                    children: [
                      const CircleAvatar(
                        backgroundColor: AppColors.lightGrey,
                        radius: 20.0,
                      ),
                      const SizedBox(
                        width: 15.0,
                      ),
                      Text(
                        "Add Note", //16 - grey3
                        style: Theme.of(context)
                            .textTheme
                            .bodyMedium!
                            .copyWith(fontSize: 16.0, color: AppColors.grey3),
                      ),
                      const Spacer(),
                      Image.asset(Assets.imagesAttachment),
                    ],
                  ),
                ),
              ),
            ),
            SizedBox(
              height: 8.0,
              child: Container(
                color: AppColors.lightWhite,
              ),
            ),
            /*-------------- List of notes -------------*/
            Padding(
              padding: const EdgeInsetsDirectional.symmetric(horizontal: 23.0),
              child: ListView.separated(
                physics: const NeverScrollableScrollPhysics(),
                shrinkWrap: true,
                itemCount: 2,
                itemBuilder: (context, index) => Padding(
                  padding:
                      const EdgeInsetsDirectional.symmetric(vertical: 15.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          const CircleAvatar(
                            backgroundColor: AppColors.lightGrey,
                            radius: 20.0,
                          ),
                          const SizedBox(
                            width: 15.0,
                          ),
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                "joe",
                                style: Theme.of(context).textTheme.bodyMedium!.copyWith(fontSize: 16.0),
                              ),
                              const SizedBox(
                                height: 5.0,
                              ),
                              // user name
                              Text("14 Feb 2021, 21:44",
                                  style: Theme.of(context)
                                      .textTheme
                                      .bodySmall!
                                      .copyWith(color: AppColors.grey2)),
                            ],
                          ),
                          const Spacer(),
                          IconButton(
                              onPressed: () {
                                // nav to edit note
                              },
                              icon: const Icon(
                                Icons.more_vert_outlined,
                                color: AppColors.lightGrey,
                              )),
                        ],
                      ),
                      const SizedBox(
                        height: 5.0,
                      ),
                      const MyDivider(
                          horizontalPadding: 0.0, color: AppColors.grey4),
                      const SizedBox(
                        height: 15.0,
                      ),
                      Text(
                        "Please find attached the error ",
                        style: Theme.of(context).textTheme.bodySmall,
                      ),
                      const SizedBox(
                        height: 15.0,
                      ),
                      const FileRow(
                        fileName: "noura",
                        fileSize: "12 MB",
                      ),
                    ],
                  ),
                ),
                separatorBuilder: (context, index) {
                  return const MyDivider(
                    horizontalPadding: 0.0,
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
