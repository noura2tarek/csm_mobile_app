import 'package:conditional_builder_null_safety/conditional_builder_null_safety.dart';
import 'package:csm_app/data/models/item_model.dart';
import 'package:csm_app/view/widgets/custom_appBar.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../../../controllers/sub_category_controller.dart';
import '../../../../widgets/create_request/custom_item_card.dart';

class SelectCategoryItemScreen extends StatelessWidget {
  const SelectCategoryItemScreen({super.key});

  @override
  Widget build(BuildContext context) {
    SubCategoryControllerImp subCatController = Get.find();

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
          String sDigitalCategoryId = Get.arguments['sDigitalCategoryId'];
          String sDigitalSubCategoryId = Get.arguments['sDigitalSubCategoryId'];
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
                  mainAxisSpacing: 1.0,
                  crossAxisSpacing: 1.0,
                  children: List.generate(
                    items.length,
                    /*-------- Category item card  -------*/
                    (index) => CustomItemCard(
                      onTab: () {
                        subCatController.getItemQuestions(
                          itemId: items[index].id,
                          sDigitalCategoryId: sDigitalCategoryId,
                          sDigitalSubCategoryId: sDigitalSubCategoryId,
                        );
                      },
                      itemModel: items[index],
                    ),
                  ),
                ),
              ),
            ),
            fallback: (context) => const Center(
              child: CircularProgressIndicator(),
            ),
          );
        },
      ),
    );
  }
}
