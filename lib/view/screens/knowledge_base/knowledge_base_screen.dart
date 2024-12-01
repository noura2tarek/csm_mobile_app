import 'package:conditional_builder_null_safety/conditional_builder_null_safety.dart';
import 'package:csm_app/controllers/knowledge_base/knowledge_base_controller.dart';
import 'package:csm_app/view/widgets/custom_appbar.dart';
import 'package:csm_app/view/widgets/empty_data_widget.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:skeletonizer/skeletonizer.dart';
import '../../../core/functions/functions.dart';
import '../../../core/utils/app_colors.dart';
import '../../../data/data_source/static/lists/lists.dart';
import '../../../data/models/knowledge_model.dart';
import '../../widgets/knowledge_Base/knowledge_card.dart';

class KnowledgeBaseScreen extends StatelessWidget {
  const KnowledgeBaseScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return GetBuilder<KnowledgeBaseControllerImp>(
      builder: (KnowledgeBaseControllerImp controller) {
        // categories
        List<String> categories = knowledgeCategories;
        List<String> knowledgeCategories1 = [categories[0], categories[1]];
        // -- All knowledge list
        List<KnowledgeData> knowledgeList = controller.knowledgeList;
        // selected knowledge list
        List<String> selectedKnowledgeCategories =
            controller.selectedKnowledgeCategories;
        List<KnowledgeData> selectedKnowledgeDataList = knowledgeList.where(
          (knowledge) {
            String mappedType = mapping(knowledge.knowledgeType ?? '');
            return selectedKnowledgeCategories.contains(mappedType) ||
                selectedKnowledgeCategories.isEmpty;
          },
        ).toList();
        return Scaffold(
          appBar: CustomAppBar(
            title: '166'.tr,
          ),
          body: Padding(
            padding: const EdgeInsetsDirectional.symmetric(horizontal: 15.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                //---- Search Bar Container ----//
                Padding(
                  padding: const EdgeInsetsDirectional.symmetric(
                    vertical: 10.0,
                  ),
                  child: GestureDetector(
                    onTap: () {
                      controller.goToSearchKnPage();
                    },
                    child: Container(
                      height: 50.0,
                      padding: const EdgeInsetsDirectional.only(
                        start: 14.0,
                        top: 14.0,
                        bottom: 14.0,
                      ),
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(10.0),
                        color: AppColors.grey300,
                      ),
                      child: Row(
                        children: [
                          const Icon(
                            Icons.search,
                            color: AppColors.black,
                          ),
                          const SizedBox(
                            width: 10.0,
                          ),
                          Text(
                            '10'.tr,
                            style:
                                Theme.of(context).textTheme.bodySmall!.copyWith(
                                      color: AppColors.black,
                                      fontSize: 14.0,
                                    ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
                //------- Filters Row -------//
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: knowledgeCategories1.map(
                    (category) {
                      return Padding(
                        padding: EdgeInsetsDirectional.only(
                          end: category == knowledgeCategories1[0] ? 10.0 : 0.0,
                        ),
                        child: FilterChip(
                          padding: const EdgeInsetsDirectional.all(8.0),
                          label: Text(
                            category,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                          ),
                          selected: controller.selectedKnowledgeCategories
                              .contains(category),
                          onSelected: (selected) {
                            controller.onKnowledgeSelected(
                              selected: selected,
                              knowledgeCategory: category,
                            );
                          },
                        ),
                      );
                    },
                  ).toList(),
                ),
                //---- Last filter option ----//
                Center(
                  child: FilterChip(
                    padding: const EdgeInsetsDirectional.all(8.0),
                    label: Text(knowledgeCategories.last),
                    selected: controller.selectedKnowledgeCategories
                        .contains(knowledgeCategories.last),
                    onSelected: (selected) {
                      controller.onKnowledgeSelected(
                        selected: selected,
                        knowledgeCategory: knowledgeCategories.last,
                      );
                    },
                  ),
                ),
                //--- Questions and answers text ---//
                Padding(
                  padding: const EdgeInsetsDirectional.only(
                    top: 15.0,
                    bottom: 15.0,
                  ),
                  child: Text(
                    '167'.tr,
                    style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                          fontSize: 17.0,
                        ),
                  ),
                ),
                //---- List of knowledge base ----//
                ConditionalBuilder(
                  condition: controller.knowledgeList.isNotEmpty ||
                      controller.knowledgeLoading,
                  builder: (context) => Expanded(
                    child: Skeletonizer(
                      enabled: controller.knowledgeLoading,
                      child: KnowledgeListWidget(
                        selectedKnowledgeDataList:
                            controller.knowledgeLoading &&
                                    selectedKnowledgeDataList.isEmpty
                                ? dummyKnowledgeData
                                : selectedKnowledgeDataList,
                        controller: controller,
                      ),
                    ),
                  ),
                  fallback: (context) {
                    return Expanded(
                      child: EmptyData(
                        text: '170'.tr,
                      ),
                    );
                  },
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}

/*-------------  Knowledge List widget -------------*/

class KnowledgeListWidget extends StatelessWidget {
  const KnowledgeListWidget({
    super.key,
    required this.selectedKnowledgeDataList,
    required this.controller,
  });

  final List<KnowledgeData> selectedKnowledgeDataList;
  final KnowledgeBaseControllerImp controller;

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      shrinkWrap: true,
      itemCount: selectedKnowledgeDataList.length,
      itemBuilder: (context, index) {
        var knowledge = selectedKnowledgeDataList[index];
        return KnowledgeCard(
          knowledge: knowledge,
          topPadding: (index == 0) ? 5.0 : 0.0,
          onTab: () {
            // go to knowledge details page
            controller.goToKnowledgeDetails(
              guiId: knowledge.guiId,
              id: knowledge.id,
            );
          },
        );
      },
    );
  }
}
