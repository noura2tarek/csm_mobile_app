import 'dart:developer';
import 'package:conditional_builder_null_safety/conditional_builder_null_safety.dart';
import 'package:csm_app/controllers/search/search_controller.dart';
import 'package:csm_app/core/localization/locale_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:substring_highlight/substring_highlight.dart';
import '../../../core/utils/app_colors.dart';
import '../../../data/models/tickets_model.dart';
import '../../widgets/create_ticket/ticket_container.dart';
import '../../widgets/myDivider.dart';

class SearchScreen extends StatelessWidget {
  const SearchScreen({super.key});

  @override
  Widget build(BuildContext context) {
    SearchControllerImp searchController = Get.find();
    LocaleController localeController = Get.find();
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
        title: SizedBox(
          height: 48.0,
          child: Column(
            //mainAxisAlignment: MainAxisAlignment.center,
            children: [
              // Auto complete text field and suggest options. //
              Autocomplete(
                optionsBuilder: (TextEditingValue textEditingValue) {
                  if (textEditingValue.text.isEmpty) {
                    return const Iterable<String>.empty();
                  } else {
                    return items
                        .where((word) => word
                            .toLowerCase()
                            .contains(textEditingValue.text.toLowerCase()))
                        .toList();
                  }
                },
                fieldViewBuilder: (context, textEditingController, focusNode,
                    onEditingComplete) {
                  searchController.searchController = textEditingController;
                  return TextField(
                    keyboardType: TextInputType.text,
                    controller: textEditingController,
                    focusNode: focusNode,
                    onEditingComplete: onEditingComplete,
                    cursorColor: AppColors.white.withOpacity(0.7),
                    style: Theme.of(context).textTheme.bodyMedium!.copyWith(
                          color: AppColors.white,
                          fontSize: 16.0,
                        ),
                    onSubmitted: (value) {
                      //searchController.search(searchString: value);
                    },
                    onChanged: (value) {
                      searchController.refreshCancel(
                          controller: textEditingController);
                    },
                    decoration: InputDecoration(
                      border: InputBorder.none,
                      hintText: '10'.tr,
                      hintStyle: Theme.of(context)
                          .textTheme
                          .bodySmall!
                          .copyWith(
                              fontSize: 16.0,
                              color: AppColors.white.withOpacity(0.7)),
                      suffixIcon: GetBuilder<SearchControllerImp>(
                        builder: (controller) {
                          return Visibility(
                            visible: controller.cancelView,
                            child: IconButton(
                                onPressed: () {
                                  controller.searchController.clear();
                                },
                                icon: const Icon(
                                  Icons.cancel_outlined,
                                  color: AppColors.white,
                                  size: 22.0,
                                )),
                          );
                        },
                      ),
                    ),
                  );
                },
                onSelected: (option) {
                  searchController.search(searchString: option.toString());
                  log(option.toString());
                },
                optionsViewBuilder:
                    (context, void Function(String) onSelected, options) {
                  return Directionality(
                    textDirection: localeController.languageValue == "English"
                        ? TextDirection.ltr
                        : TextDirection.rtl,
                    child: SizedBox(
                      width: double.infinity,
                      child: Material(
                        elevation: 4.0,
                        color: AppColors.white,
                        child: ListView.separated(
                            itemBuilder: (context, index) {
                              final option = options.elementAt(index);
                              return Directionality(
                                textDirection:
                                    localeController.languageValue == "English"
                                        ? TextDirection.ltr
                                        : TextDirection.rtl,
                                child: Padding(
                                  padding:
                                      const EdgeInsetsDirectional.symmetric(
                                          horizontal: 56.0),
                                  child: ListTile(
                                    title: SubstringHighlight(
                                      text: option.toString(),
                                      textStyle: const TextStyle(
                                        fontSize: 17.0,
                                        color: AppColors.black,
                                      ),
                                      term: searchController
                                          .searchController.text,
                                      textStyleHighlight: const TextStyle(
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                    onTap: () {
                                      onSelected(option.toString());
                                    },
                                  ),
                                ),
                              );
                            },
                            separatorBuilder: (context, index) => const Padding(
                                  padding: EdgeInsets.symmetric(vertical: 0.5),
                                  child: MyDivider(horizontalPadding: 0.0),
                                ),
                            itemCount: options.length),
                      ),
                    ),
                  );
                },
              ),
            ],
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
                return GetX<SearchControllerImp>(
                  builder: (controller) => Center(
                      child: Text(
                    controller.noResults.value,
                    style: Theme.of(context).textTheme.bodyMedium,
                  )),
                );
              },
            );
          },
        ),
      ),
    );
  }
}
