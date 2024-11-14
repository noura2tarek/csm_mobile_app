import 'package:conditional_builder_null_safety/conditional_builder_null_safety.dart';
import 'package:csm_app/data/models/knowledge_model.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../controllers/knowledge_base/search_kn_controller.dart';
import '../../widgets/search/auto_complete_field.dart';
import '../../widgets/knowledge_Base/knowledge_card.dart';

class SearchKnowledgeScreen extends StatelessWidget {
  const SearchKnowledgeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    TextEditingController textEditingController = TextEditingController();
    SearchKnControllerImp searchController = Get.find();
    textEditingController = searchController.searchController;
    List<String> knowledgeStrings = searchController.knowledgeStrings;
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
        title: AutoCompleteField(
          items: knowledgeStrings,
          cancelIconVisibility: searchController.cancelView,
          onChangedF: (value) {
            searchController.refreshCancel(
                controller: textEditingController);
          },
          onSelectedF: (value) {
            searchController.search(searchKey: value.toString().trim());
          },
          onSubmittedF: (value) {
            searchController.search(searchKey: value.toString().trim());
          },
          languageValue: searchController.localeController.languageValue,
          sTextEditingController: textEditingController,
        ),
        // TextField(
        //   keyboardType: TextInputType.text,
        //   controller: searchController.searchController,
        //   onEditingComplete: () {},
        //   cursorColor: AppColors.white.withOpacity(0.7),
        //   style: Theme.of(context).textTheme.bodyMedium!.copyWith(
        //         color: AppColors.white,
        //         fontSize: 16.0,
        //       ),
        //   onSubmitted: (value) {
        //     searchController.search(searchKey: value.trim());
        //   },
        //   onChanged: (value) {
        //     searchController.refreshCancel(controller: textEditingController);
        //   },
        //   decoration: InputDecoration(
        //     border: InputBorder.none,
        //     hintText: '10'.tr,
        //     hintStyle: Theme.of(context).textTheme.bodySmall!.copyWith(
        //         fontSize: 16.0, color: AppColors.white.withOpacity(0.7)),
        //     suffixIcon: GetBuilder<SearchKnControllerImp>(
        //       builder: (controller) {
        //         return Visibility(
        //           visible: controller.cancelView,
        //           child: IconButton(
        //               onPressed: () {
        //                 controller.searchController.clear();
        //               },
        //               icon: const Icon(
        //                 Icons.cancel_outlined,
        //                 color: AppColors.white,
        //                 size: 22.0,
        //               )),
        //         );
        //       },
        //     ),
        //   ),
        // ),
      ),
      body: GetX<SearchKnControllerImp>(
        builder: (controller) {
          List<KnowledgeData> knowledgeListD = [];
          knowledgeListD = controller.knowledgeList;
          return ConditionalBuilder(
            condition: knowledgeListD.isNotEmpty,
            builder: (context) => ListView.builder(
              itemCount: knowledgeListD.length,
              itemBuilder: (context, index) {
                var knowledge = knowledgeListD[index];
                return KnowledgeCard(
                  knowledge: knowledge,
                  topPadding: (index == 0) ? 10.0 : 0.0,
                  onTab: () {
                    // go to knowledge details page
                    controller.goToKnowledgeDetails(
                      guiId: knowledge.guiId,
                      id: knowledge.id,
                    );
                  },
                );
              },
            ),
            fallback: (context) {
              return GetX<SearchKnControllerImp>(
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
    );
  }
}
