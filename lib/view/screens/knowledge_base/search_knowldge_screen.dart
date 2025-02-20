import 'package:conditional_builder_null_safety/conditional_builder_null_safety.dart';
import 'package:csm_app/data/models/knowledge_model.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../controllers/knowledge_base/search_kn_controller.dart';
import '../../widgets/search/auto_complete_field.dart';
import '../../widgets/knowledge_Base/knowledge_card.dart';
import '../../widgets/search/no_results_text.dart';

class SearchKnowledgeScreen extends StatelessWidget {
  const SearchKnowledgeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    TextEditingController textEditingController = TextEditingController();
    SearchKnControllerImp searchController = Get.find<SearchKnControllerImp>();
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
        title: Column(
          children: [
            GetBuilder<SearchKnControllerImp>(
              builder: (controller) => AutoCompleteField(
                items: knowledgeStrings,
                cancelIconOnPressed: searchController.cancelSearch,
                cancelIconVisibility: controller.cancelView,
                onChangedF: (value) {
                  searchController.refreshCancel(
                    searchString: value,
                  );
                },
                onSelectedF: (value) {
                  searchController.searchKn(searchKey: value.toString().trim());
                },
                onSubmittedF: (value) {
                  searchController.searchKn(searchKey: value.toString().trim());
                },
                languageValue: searchController.localeController.languageValue,
                sTextEditingController: textEditingController,
              ),
            ),
            GetX<SearchKnControllerImp>(
              builder: (controller) => Visibility(
                  visible: controller.isLoading.value,
                  child: const LinearProgressIndicator()),
            )
          ],
        ),
      ),
      body: GetX<SearchKnControllerImp>(
        builder: (controller) {
          List<KnowledgeData> knowledgeListD = [];
          knowledgeListD = controller.knowledgeList;
          return Padding(
            padding: const EdgeInsetsDirectional.symmetric(horizontal: 10.0),
            child: ConditionalBuilder(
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
                    child: NoResultsText(
                      text: controller.noResults.value,
                    ),
                  ),
                );
              },
            ),
          );
        },
      ),
    );
  }
}
