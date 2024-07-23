import 'package:csm_app/controllers/home_controller.dart';
import 'package:csm_app/core/utils/app_images.dart';
import 'package:csm_app/core/utils/app_strings_en.dart';
import 'package:csm_app/core/values/values.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:get/get.dart';
import '../../../core/utils/app_colors.dart';
import '../../widgets/home/custom_column.dart';
import '../../widgets/create_ticket/ticket_container.dart';
import '../../widgets/home/custom_row.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    HomeControllerImp controller = Get.put(HomeControllerImp());
    return SingleChildScrollView(
      child: Column(
        children: [
          /* ----------- choose create ticket, quick ticket or knowledge. row ---------- */
          Padding(
            padding: const EdgeInsetsDirectional.only(start: 21.0, top: 21.0),
            child: Row(
              children: [
                CustomColumn(
                  onTab: () {
                    controller.goToChooseTicketType();
                  },
                  circleBackGroundColor: AppColors.lightRedColor,
                  imageLink: Assets.imagesRequestIcon,
                  text: '11'.tr,
                ),
                const SizedBox(
                  width: 15.0,
                ),
                CustomColumn(
                  onTab: () {
                    controller.goToQuickTicket();
                  },
                  circleBackGroundColor: AppColors.lightPurple,
                  imageLink: Assets.imagesIncidentIcon,
                  text: '12'.tr,
                ),
                const SizedBox(
                  width: 15.0,
                ),
                CustomColumn(
                  onTab: () {
                    controller.goToKnowledgeBase();
                  },
                  circleBackGroundColor: AppColors.lightPurple,
                  imageLink: Assets.imagesBook,
                  text: '13'.tr,
                ),
              ],
            ),
          ),
          const SizedBox(height: 25.0),
          SizedBox(
            height: 14.0,
            child: Container(
              color: AppColors.lightWhite,
            ),
          ),
          const SizedBox(height: 25.0),
          /* ------------ My open Tickets & view all Texts ----------- */
          Padding(
            padding: const EdgeInsetsDirectional.symmetric(horizontal: 21.0),
            child: CustomRow(
              title: '14'.tr,
              onPressed: () {
                controller.goToMyOpenTickets();
              },
            ),
          ),
          const SizedBox(height: 10.0),
          /* ----------- list view horizontal of my open tickets ---------- */
          Padding(
            padding: const EdgeInsetsDirectional.symmetric(horizontal: 21.0),
            child: SizedBox(
              height: 149.0,
              child: ListView.separated(
                scrollDirection: Axis.horizontal,
                shrinkWrap: true,
                itemBuilder: (context, index) {
                  return TicketContainer(
                    ticketStatus: '16'.tr,
                    ticketId: AppStringsEn.randomId,
                    title: '17'.tr,
                    date: AppStringsEn.randomDate,
                    beforeDate: '18'.tr,
                    widthStatusContainer: 84.0,
                    onTab: () {
                      controller.goToRequestDetails();
                    },
                  );
                },
                separatorBuilder: (context, index) {
                  return const SizedBox(
                    width: 5.0,
                  );
                },
                // change the count according to the list of tickets
                itemCount: 5,
              ),
            ),
          ),
          const SizedBox(height: 25.0),
          SizedBox(
            height: 14.0,
            child: Container(
              color: AppColors.lightWhite,
            ),
          ),
          const SizedBox(height: 25.0),
          /* ------------ My Approvals & view all Texts ----------- */
          Visibility(
            visible: isManager,
            child: Padding(
              padding: const EdgeInsetsDirectional.symmetric(horizontal: 21.0),
              child: CustomRow(
                title: '19'.tr,
                onPressed: () => controller.goToMyApprovals(),
              ),
            ),
          ),
          Visibility(
            visible: isManager,
            child: const SizedBox(height: 10.0),
          ),
          /* ----------- List horizontal of my Approvals ---------- */
          Visibility(
            visible: isManager,
            child: Padding(
              padding: const EdgeInsetsDirectional.symmetric(horizontal: 21.0),
              child: SizedBox(
                height: 149.0,
                child: ListView.separated(
                  scrollDirection: Axis.horizontal,
                  shrinkWrap: true,
                  itemBuilder: (context, index) {
                    return TicketContainer(
                      ticketId: AppStringsEn.randomId,
                      ticketStatus: '20'.tr,
                      title: '21'.tr,
                      date: AppStringsEn.randomDate,
                      beforeDate: '22'.tr,
                      widthStatusContainer: 127.0,
                      onTab: () {
                        controller.goToApprovalDetails();
                      },
                    );
                  },
                  separatorBuilder: (context, index) {
                    return const SizedBox(
                      width: 10.0,
                    );
                  },
                  // change the count according to the list of tickets
                  itemCount: 5,
                ),
              ),
            ),
          ),
          const SizedBox(
            height: 20.0,
          ),
        ],
      ),
    );
  }
}
