import 'package:conditional_builder_null_safety/conditional_builder_null_safety.dart';
import 'package:csm_app/controllers/open_tickets/open_tickets_controller.dart';
import 'package:csm_app/core/utils/app_strings_en.dart';
import 'package:csm_app/data/models/tickets_model.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:skeletonizer/skeletonizer.dart';
import '../../../../data/data_source/static/lists/lists.dart';
import '../../../widgets/create_ticket/ticket_container.dart';
import '../../../widgets/custom_appbar.dart';
import 'package:pull_to_refresh/pull_to_refresh.dart' as refresh;
import '../../../widgets/open_tickets/empty_open_tickets.dart';

class MyOpenTicketsScreen extends StatelessWidget {
  const MyOpenTicketsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    OpenTicketsControllerImp openTicketsController =
        Get.find<OpenTicketsControllerImp>();
    return Scaffold(
      appBar: CustomAppBar(
        title: '14'.tr,
      ),
      body: refresh.SmartRefresher(
        enablePullUp: false,
        enablePullDown: true,
        footer: refresh.CustomFooter(
          builder: (BuildContext context, refresh.LoadStatus? mode) {
            Widget body;
            if (mode == refresh.LoadStatus.idle) {
              body = const Text(AppStringsEn.pullUpLoad);
            } else if (mode == refresh.LoadStatus.loading) {
              body = const CupertinoActivityIndicator();
            } else if (mode == refresh.LoadStatus.failed) {
              body = const Text(AppStringsEn.loadFailed);
            } else if (mode == refresh.LoadStatus.canLoading) {
              body = const Text(AppStringsEn.releaseToLoadMore);
            } else {
              body = const Text(AppStringsEn.noMoreData);
            }
            return SizedBox(
              height: 55.0,
              child: Center(child: body),
            );
          },
        ),
        controller: openTicketsController.refreshController,
        onRefresh: openTicketsController.onRefresh,
        onLoading: openTicketsController.onLoading,
        child: Padding(
          padding: const EdgeInsetsDirectional.all(10.0),
          /*--------- List of open tickets --------*/
          child: GetBuilder<OpenTicketsControllerImp>(
            builder: (controller) {
              List<TicketData> ticketsList = [];
              ticketsList = openTicketsController.ticketsList;
              return ConditionalBuilder(
                condition: ticketsList.isNotEmpty ||
                    openTicketsController.openTicketsLoading.value,
                builder: (context) => RefreshIndicator(
                  onRefresh: openTicketsController.onRefresh,
                  child: Skeletonizer(
                    enabled: openTicketsController.openTicketsLoading.value,
                    child: OpenTicketsList(
                      ticketsList:
                          openTicketsController.openTicketsLoading.value &&
                                  ticketsList.isEmpty
                              ? dummyTicketData
                              : ticketsList,
                      controller: openTicketsController,
                    ),
                  ),
                ),
                fallback: (context) {
                  return const EmptyOpenTickets();
                },
              );
            },
          ),
        ),
      ),
    );
  }
}

////////////////////////////////////////////////
/*---------- Open tickets list widget ----------*/
class OpenTicketsList extends StatelessWidget {
  const OpenTicketsList({
    super.key,
    required this.ticketsList,
    required this.controller,
  });

  final List<TicketData> ticketsList;
  final OpenTicketsControllerImp controller;

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      scrollDirection: Axis.vertical,
      itemBuilder: (context, index) {
        return TicketContainer(
          ticketType: ticketsList[index].ticketType,
          digitalItemName: ticketsList[index].digitalCatalogItem,
          createdFrom: ticketsList[index].createdFrom,
          status: ticketsList[index].status,
          description: ticketsList[index].description,
          summary: ticketsList[index].summary,
          guiId: ticketsList[index].guiId,
          openedDate: ticketsList[index].openedDate,
          beforeDate: '17'.tr,
          onTab: () {
            controller.goToTicketDetails(
              guiId: ticketsList[index].guiId,
              id: ticketsList[index].id,
              ticketType: ticketsList[index].ticketType,
            );
          },
        );
      },
      itemCount: ticketsList.length,
    );
  }
}
