import 'package:conditional_builder_null_safety/conditional_builder_null_safety.dart';
import 'package:csm_app/data/models/item_model.dart';
import 'package:csm_app/view/widgets/custom_appBar.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../../../controllers/category/category_item_controller.dart';
import '../../../../../controllers/category/sub_category_controller.dart';
import '../../../../widgets/create_request/custom_item_card.dart';
import '../../../../widgets/loading_widgets/item_loading_widget.dart';

class SelectCategoryItemScreen extends StatelessWidget {
  const SelectCategoryItemScreen({super.key});

  @override
  Widget build(BuildContext context) {
    CategoryItemControllerImp categoryItemController = Get.find();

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
          return ConditionalBuilder(
            condition: items.isNotEmpty,
            builder: (context) => SingleChildScrollView(
              child: Padding(
                padding: const EdgeInsetsDirectional.all(7.0),
                /*----------- Categories items list  ----------*/
                child: GridView.count(
                  scrollDirection: Axis.vertical,
                  physics: const NeverScrollableScrollPhysics(),
                  shrinkWrap: true,
                  crossAxisCount: 2,
                  children: List.generate(
                    items.length,
                    /*-------- Category item card  -------*/
                    (index) => CustomItemCard(
                      onTab: () {
                        //   categoryItemController.sDigitalItemId = items[index].id;
                        categoryItemController.getItemQuestions(
                          itemId: items[index].id,
                        );
                      },
                      itemModel: items[index],
                    ),
                  ),
                ),
              ),
            ),
            fallback: (context) {
              if (controller.isLoading) {
                return const ItemLoadingWidget();
              } else {
                return Center(
                    child: Text(
                  'No Items Found',
                  style: Theme.of(context).textTheme.bodyMedium,
                ));
              }
            },
          );
        },
      ),
    );
  }
}
