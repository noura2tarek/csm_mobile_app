import 'package:conditional_builder_null_safety/conditional_builder_null_safety.dart';
import 'package:csm_app/controllers/open_tickets/open_tickets_controller.dart';
import 'package:csm_app/data/models/open_tickets_model.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../widgets/create_ticket/ticket_container.dart';
import '../../../widgets/custom_appBar.dart';

class MyOpenTicketsScreen extends StatelessWidget {
  const MyOpenTicketsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBar(
        title: '14'.tr,
      ),
      body: Padding(
        padding: const EdgeInsetsDirectional.symmetric(
            horizontal: 10.0, vertical: 10.0),
        /*--------- List of open tickets --------*/
        child: GetX<OpenTicketsControllerImp>(
          builder: (controller) {
            List<TicketData>? ticketsList;
            ticketsList = controller.ticketsList;
            return ConditionalBuilder(
              condition: ticketsList.isNotEmpty,
              builder: (context) => ListView.builder(
                scrollDirection: Axis.vertical,
                itemBuilder: (context, index) {
                  return TicketContainer(
                    status: ticketsList?[index].status,
                    description: ticketsList?[index].description,
                    guiId: ticketsList?[index].guiId,
                    openedDate: ticketsList?[index].openedDate,
                    beforeDate: '18'.tr,
                    widthStatusContainer: 84.0,
                    onTab: () {
                      controller.goToTicketDetails(
                        guiId: ticketsList?[index].guiId,
                        id: ticketsList?[index].id,
                        incidentType: ticketsList?[index].incidentType,
                      );
                    },
                  );
                },
                itemCount: ticketsList?.length,
              ),
              fallback: (context) => const Center(child: CircularProgressIndicator()),
            );
          },
        ),
      ),
    );
  }
}

//CustomTicketsScaffold(
//       pageTitle: '14'.tr,
//       ticketStatus: '16'.tr,
//       ticketId: AppStringsEn.randomId,
//       title: '17'.tr,
//       date: AppStringsEn.randomDate,
//       beforeDate: '18'.tr,
//       widthStatusContainer: 84.0,
//       itemCount: 5,
//       onTab: () {
//         // nav to request ot incident  details
//         Get.toNamed(AppRoutes.requestDetailsRoute);
//       },
//     );
