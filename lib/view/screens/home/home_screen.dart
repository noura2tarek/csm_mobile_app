import 'package:csm_app/core/utils/app_images.dart';
import 'package:csm_app/core/utils/app_routes.dart';
import 'package:csm_app/core/utils/app_strings_en.dart';
import 'package:csm_app/core/utils/app_styles.dart';
import 'package:flutter/material.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_navigation/get_navigation.dart';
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
            padding: const EdgeInsets.only(left: 21.0, top: 21.0),
            child: Row(
              children: [
                CustomColumn(
                  onTab: () {
                    // nav to choose ticket type page
                    Get.toNamed(AppRoutes.chooseTicketTypeRoute);
                  },
                  circleBackGroundColor: AppColors.lightRedColor,
                  imageLink: Assets.imagesRequestIcon,
                  text: AppStringsEn.createTicket,
                ),
                const SizedBox(
                  width: 15.0,
                ),
                CustomColumn(
                  onTab: () {
                    // nav to quick ticket page
                  },
                  circleBackGroundColor: AppColors.lightPurple,
                  imageLink: Assets.imagesIncidentIcon,
                  text: AppStringsEn.quickTicket,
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
                  text: AppStringsEn.knowledgeBase,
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
            padding: const EdgeInsets.symmetric(horizontal: 21.0),
            child: Row(
              children: [
                const Text(
                  AppStringsEn.myOpenTickets,
                  style: AppStyles.poppinsStyle18,
                ),
                const Spacer(),
                TextButton(
                    onPressed: () {
                      // nav to my open tickets page
                    },
                    child: Text(
                      AppStringsEn.viewAll,
                      style: AppStyles.poppinsRegularStyle14(),
                    )),
              ],
            ),
          ),
          const SizedBox(height: 25.0),
          /* ----------- list view horizontal of my open tickets ---------- */
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 21.0),
            child: SizedBox(
              height: 149.0,
              child: ListView.separated(
                scrollDirection: Axis.horizontal,
                itemBuilder: (context, index) {
                  return TicketContainer(
                    ticketStatus: AppStringsEn.pending,
                    ticketId: AppStringsEn.randomId,
                    title: AppStringsEn.randomRequest,
                    date: AppStringsEn.randomDate,
                    beforeDate: AppStringsEn.opened,
                    widthStatusContainer: 84.0,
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
            padding: const EdgeInsets.symmetric(horizontal: 21.0),
            child: Row(
              children: [
                const Text(
                  AppStringsEn.myApprovals,
                  style: AppStyles.poppinsStyle18,
                ),
                const Spacer(),
                TextButton(
                    onPressed: () {
                      // nav to my Approvals page for manager of customer
                    },
                    child: Text(
                      AppStringsEn.viewAll,
                      style: AppStyles.poppinsRegularStyle14(),
                    )),
              ],
            ),
          ),
          const SizedBox(height: 25.0),
          /* ----------- List horizontal of my Approvals ---------- */
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 21.0),
            child: SizedBox(
              height: 149.0,
              child: ListView.separated(
                scrollDirection: Axis.horizontal,
                itemBuilder: (context, index) {
                  // separate this item
                  return TicketContainer(
                    ticketId: AppStringsEn.randomId,
                    ticketStatus: AppStringsEn.pendingApproval,
                    title: AppStringsEn.laptopRequest,
                    date: AppStringsEn.randomDate,
                    beforeDate: AppStringsEn.submitted,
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
