import 'package:conditional_builder_null_safety/conditional_builder_null_safety.dart';
import 'package:csm_app/data/models/item_model.dart';
import 'package:csm_app/view/widgets/create_ticket/create_request/custom_item_card.dart';
import 'package:csm_app/view/widgets/custom_appbar.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:skeletonizer/skeletonizer.dart';
import '../../../../../controllers/category/category_item_controller.dart';
import '../../../../../controllers/category/sub_category_controller.dart';
import '../../../../../data/data_source/static/lists/lists.dart';

class SelectCategoryItemScreen extends StatelessWidget {
  const SelectCategoryItemScreen({super.key});

  @override
  Widget build(BuildContext context) {
    CategoryItemControllerImp categoryItemController =
        Get.find<CategoryItemControllerImp>();

    return Scaffold(
      appBar: CustomAppBar(
        title: '66'.tr,
      ),
      body: GetBuilder<SubCategoryControllerImp>(
        builder: (controller) {
          List<ItemData> items = [];
          if (controller.itemsList.isNotEmpty) {
            items = controller.itemsList;
          }
          //-- Items Grid view list --//
          return ConditionalBuilder(
            condition: items.isNotEmpty || controller.isLoading,
            builder: (context) => Padding(
              padding: const EdgeInsetsDirectional.all(9.0),
              child: Skeletonizer(
                enabled: controller.isLoading,
                child: ItemsListWidget(
                    items: controller.isLoading ? dummyItems : items,
                    categoryItemController: categoryItemController),
              ),
            ),
            fallback: (context) {
              return Center(
                child: Text(
                  '146'.tr,
                  style: Theme.of(context).textTheme.bodyMedium,
                ),
              );
            },
          );
        },
      ),
    );
  }
}

///////////////////////////////////////////
//----- Items Grid view list widget -----//
class ItemsListWidget extends StatelessWidget {
  const ItemsListWidget({
    super.key,
    required this.items,
    required this.categoryItemController,
  });

  final List<ItemData> items;
  final CategoryItemControllerImp categoryItemController;

  @override
  Widget build(BuildContext context) {
    return GridView.builder(
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        mainAxisSpacing: 9.0,
        crossAxisSpacing: 9.0,
      ),
      itemCount: items.length,
      itemBuilder: (context, index) => CustomItemCard(
        onTab: () {
          categoryItemController.getItemQuestions(
            itemId: items[index].id,
          );
        },
        itemModel: items[index],
      ),
    );
  }
}
