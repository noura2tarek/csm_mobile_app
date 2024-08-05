import 'package:conditional_builder_null_safety/conditional_builder_null_safety.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../../../controllers/sub_category_controller.dart';
import '../../../../../core/utils/app_routes.dart';
import '../../../../../core/utils/app_strings_en.dart';
import '../../../../../data/models/item_model.dart';
import '../../../../widgets/custom_appBar.dart';
import '../../../../widgets/myDivider.dart';
import '../../../../widgets/select_category/custom_list_tile.dart';

class SelectIncidentIssue extends StatelessWidget {
  SelectIncidentIssue({super.key});

  List<String> issues = [
    AppStringsEn.networkDown,
    AppStringsEn.networkPerformanceIssue,
  ];


  @override
  Widget build(BuildContext context) {
    SubCategoryControllerImp subCatController = Get.find();
    String sDigitalCategoryId = Get.arguments['sDigitalCategoryId'];
    String sDigitalCategoryName = Get.arguments['sDigitalCategoryName'];
    String sDigitalSubCategoryId = Get.arguments['sDigitalSubCategoryId'];
    String sDigitalSubCategoryName = Get.arguments['sDigitalSubCategoryName'];

    List<ItemData> issuesList = [];
    if (subCatController.itemsList.isNotEmpty) {
      issuesList = subCatController.itemsList;
    }
    return Scaffold(
      appBar: CustomAppBar(
        title: '65'.tr,
      ),
      body: ConditionalBuilder(
        condition: subCatController.itemsList.isNotEmpty,
        builder: (context) => Padding(
          padding: const EdgeInsetsDirectional.only(top: 8.0),
          /*----------- Issues list of sub category ----------*/
          child: ListView.separated(
            itemCount: issuesList.length,
            scrollDirection: Axis.vertical,
            itemBuilder: (context, index) {
              /*-------- Issue card  -------*/
              return CustomListTile(
                leadingIcon: null,
                itemTitle: issuesList[index].catalogItemName,
                onTab: () {
                  Get.toNamed(AppRoutes.createIncidentRoute, arguments: {
                    'sDigitalCategoryId': sDigitalCategoryId,
                    'sDigitalCategoryName' : sDigitalCategoryName,
                    "sDigitalSubCategoryId": sDigitalSubCategoryId,
                    "sDigitalSubCategoryName": sDigitalSubCategoryName,
                    "sDigitalItemId": issuesList[index].id,
                    "sDigitalItemName": issuesList[index].catalogItemName,
                  });
                },
              );
            },
            separatorBuilder: (context, index) {
              return const MyDivider(
                horizontalPadding: 0.0,
              );
            },
          ),
        ),
        fallback: (context) => const Center(
          child: CircularProgressIndicator(),
        ),
      ),
    );
  }
}
