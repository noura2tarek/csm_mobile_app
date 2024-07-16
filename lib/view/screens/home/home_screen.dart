import 'package:csm_app/core/utils/app_images.dart';
import 'package:csm_app/core/utils/app_routes.dart';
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

// make it with controller
//home screen for customer
//go to quick ticket route
// go to choose ticket type route
// go to knowledge base
// go to my open tickets route
// go to my approvals route
class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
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
                    // nav to choose ticket type page
                    Get.toNamed(AppRoutes.chooseTicketTypeRoute);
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
                    // nav to quick ticket page
                    Get.toNamed(AppRoutes.quickTicketRoute);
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
                    // nav to knowledge base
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
              onPressed: () => // nav to my open tickets page
                  Get.toNamed(AppRoutes.myOpenTicketsRoute),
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
                      // nav to request details
                      Get.toNamed(AppRoutes.requestDetailsRoute);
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
                  // nav to my Approvals page for manager of customer
                  onPressed: () => Get.toNamed(AppRoutes.myApprovalsRoute)),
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
                        // nav to request details
                        Get.toNamed(AppRoutes.approvalDetailsRoute);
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
