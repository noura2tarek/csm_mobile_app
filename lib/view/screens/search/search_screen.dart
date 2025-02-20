import 'package:conditional_builder_null_safety/conditional_builder_null_safety.dart';
import 'package:csm_app/core/localization/locale_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../controllers/search/search_ticket_controller.dart';
import '../../../data/models/tickets_model.dart';
import '../../widgets/search/auto_complete_field.dart';
import '../../widgets/create_ticket/ticket_container.dart';
import '../../widgets/search/no_results_text.dart';

class SearchScreen extends StatelessWidget {
  const SearchScreen({super.key});

  @override
  Widget build(BuildContext context) {
    TextEditingController textEditingController = TextEditingController();
    SearchControllerImp searchController = Get.find<SearchControllerImp>();
    textEditingController = searchController.searchController;
    LocaleController localeController = Get.find<LocaleController>();
    List<String> items = searchController.stringItems;
    return Scaffold(
      appBar: AppBar(
        centerTitle: false,
        leading: IconButton(
          icon: const Icon(
            Icons.arrow_back_ios,
            size: 18.0,
          ),
          onPressed: () {
            Get.back();
          },
        ),
        title: Column(
          children: [
            // Auto complete text field and suggest options. //
            GetBuilder<SearchControllerImp>(
              builder: (controller) => AutoCompleteField(
                items: items,
                cancelIconVisibility: controller.cancelView,
                cancelIconOnPressed: searchController.cancelSearch,
                onChangedF: (value) {
                  searchController.refreshCancel(
                    searchString: value,
                  );
                },
                onSelectedF: (value) {
                  searchController.search(searchString: value.toString());
                },
                onSubmittedF: (value) {
                  searchController.search(searchString: value.toString());
                },
                languageValue: localeController.languageValue,
                sTextEditingController: textEditingController,
              ),
            ),
            GetX<SearchControllerImp>(
              builder: (controller) => Visibility(
                visible: controller.isLoading.value,
                child: const LinearProgressIndicator(),
              ),
            ),
          ],
        ),
      ),
      body: GetX<SearchControllerImp>(
        builder: (controller) {
          List<TicketData> ticketsList = [];
          ticketsList = controller.ticketsList;
          return Padding(
            padding: const EdgeInsetsDirectional.symmetric(
                horizontal: 10.0, vertical: 10.0),
            /*--------- List of tickets in result of search --------*/
            child: ConditionalBuilder(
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
              ),
              fallback: (context) {
                return GetX<SearchControllerImp>(
                  builder: (controller) => Center(
                      child: NoResultsText(
                    text: controller.noResults.value,
                  )),
                );
              },
            ),
          );
        },
      ),
    );
  }
}
/////////////////////////////////////////

