import 'package:conditional_builder_null_safety/conditional_builder_null_safety.dart';
import 'package:csm_app/controllers/open_tickets/open_tickets_controller.dart';
import 'package:csm_app/data/models/open_tickets_model.dart';
import 'package:csm_app/view/widgets/open_tickets/empty_open_tickets.dart';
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
                    createdFrom: ticketsList?[index].createdFrom,
                    status: ticketsList?[index].status,
                    description: ticketsList?[index].description,
                    guiId: ticketsList?[index].guiId,
                    openedDate: ticketsList?[index].openedDate,
                    beforeDate: '17'.tr,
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
              fallback: (context) {
                Future.delayed(const Duration(milliseconds: 1000)).then((_) {});
                return const EmptyOpenTickets();
              },
            );
          },
        ),
      ),
    );
  }
}
