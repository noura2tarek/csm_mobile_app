import 'package:conditional_builder_null_safety/conditional_builder_null_safety.dart';
import 'package:csm_app/controllers/search/search_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../core/utils/app_colors.dart';
import '../../../data/models/tickets_model.dart';
import '../../widgets/create_ticket/ticket_container.dart';

class SearchScreen extends StatelessWidget {
  const SearchScreen({super.key});

  @override
  Widget build(BuildContext context) {
    SearchControllerImp searchController = Get.find();
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(
            Icons.arrow_back_ios,
            size: 18.0,
          ),
          onPressed: () {
            Get.back();
          },
        ),
        title: TextFormField(
          controller: searchController.searchController,
          keyboardType: TextInputType.text,
          cursorColor: AppColors.white.withOpacity(0.7),
          style: Theme.of(context).textTheme.bodyMedium!.copyWith(
                color: AppColors.white,
                fontSize: 16.0,
              ),
          onChanged: (value) {
            searchController.searchController.text.isNotEmpty
                ? searchController.search(
                    searchString: searchController.searchController.text)
                : null;
          },
          onFieldSubmitted: (value) {
            // searchController.search(searchString: searchController.searchController.text);
          },
          decoration: InputDecoration(
            border: InputBorder.none,
            enabledBorder: InputBorder.none,
            focusedBorder: InputBorder.none,
            hintText: '10'.tr,
            hintStyle: Theme.of(context).textTheme.bodySmall!.copyWith(
                fontSize: 14.0, color: AppColors.white.withOpacity(0.7)),
          ),
        ),
      ),
      body: Padding(
        padding: const EdgeInsetsDirectional.symmetric(
            horizontal: 10.0, vertical: 10.0),
        /*--------- List of tickets in result of search --------*/
        child: GetX<SearchControllerImp>(
          builder: (controller) {
            List<TicketData> ticketsList = [];
            ticketsList = controller.ticketsList;
            return ConditionalBuilder(
              condition: ticketsList.isNotEmpty,
              builder: (context) => ListView.builder(
                scrollDirection: Axis.vertical,
                itemBuilder: (context, index) {
                  return TicketContainer(
                    ticketType: ticketsList[index].ticketType,
                    digitalItemName: ticketsList[index].digitalCatalogItem,
                    createdFrom: ticketsList[index].createdFrom,
                    status: ticketsList[index].status,
                    description: ticketsList[index].description,
                    guiId: ticketsList[index].guiId,
                    openedDate: ticketsList[index].openedDate,
                    beforeDate: '17'.tr,
                    widthStatusContainer: 84.0,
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
              ),
              fallback: (context) {
                return const Center(child: Text('No Results Found'));
              },
            );
          },
        ),
      ),
    );
  }
}
