import 'package:csm_app/core/utils/app_images.dart';
import 'package:csm_app/core/utils/app_routes.dart';
import 'package:csm_app/core/utils/app_strings_en.dart';
import 'package:csm_app/core/utils/app_styles.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../core/utils/app_colors.dart';
import '../../widgets/home/custom_column.dart';
import '../../widgets/create_ticket/ticket_container.dart';

// make it with controller
//home screen for customer
class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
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
            child: Row(
              children: [
                Text(
                  '14'.tr,
                  style: AppStyles.poppinsStyle18,
                ),
                const Spacer(),
                TextButton(
                    onPressed: () {
                      // nav to my open tickets page
                      Get.toNamed(AppRoutes.myOpenTicketsRoute);
                    },
                    child: Text(
                      '15'.tr,
                      style: AppStyles.poppinsRegularStyle14(),
                    )),
              ],
            ),
          ),
          const SizedBox(height: 10.0),
          /* ----------- list view horizontal of my open tickets ---------- */
          Padding(
            padding: const EdgeInsetsDirectional.symmetric(horizontal: 21.0),
            child: SizedBox(
              height: 149.0, //149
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
          Padding(
            padding: const EdgeInsetsDirectional.symmetric(horizontal: 21.0),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  '19'.tr,
                  style: AppStyles.poppinsStyle18,
                ),
                TextButton(
                    onPressed: () {
                      // nav to my Approvals page for manager of customer
                      Get.toNamed(AppRoutes.myApprovalsRoute);
                    },
                    child: Text(
                      '15'.tr,
                      style: AppStyles.poppinsRegularStyle14(),
                    )),
              ],
            ),
          ),
          const SizedBox(height: 10.0),
          /* ----------- List horizontal of my Approvals ---------- */
          Padding(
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
          const SizedBox(
            height: 20.0,
          ),
        ],
      ),
    );
  }
}
