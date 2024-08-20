import 'package:conditional_builder_null_safety/conditional_builder_null_safety.dart';
import 'package:csm_app/controllers/issue_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../../../controllers/category/sub_category_controller.dart';
import '../../../../../data/models/item_model.dart';
import '../../../../widgets/custom_appBar.dart';
import '../../../../widgets/myDivider.dart';
import '../../../../widgets/select_category/custom_list_tile.dart';

class SelectIncidentIssue extends StatelessWidget {
  const SelectIncidentIssue({super.key});

  // List<String> issues = [
  //   AppStringsEn.networkDown,
  //   AppStringsEn.networkPerformanceIssue,
  // ];

  @override
  Widget build(BuildContext context) {
    IssueControllerImp issueController =
        Get.put(IssueControllerImp(), permanent: false);

    return Scaffold(
      appBar: CustomAppBar(
        title: '65'.tr,
      ),
      body: GetBuilder<SubCategoryControllerImp>(
        builder: (controller) {
          List<ItemData> issuesList = [];
          if (controller.itemsList.isNotEmpty) {
            issuesList = controller.itemsList;
          }
          return ConditionalBuilder(
            condition: issuesList.isNotEmpty,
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
                      issueController.continueMethod(
                          issueId: issuesList[index].id,
                          issueName: issuesList[index].catalogItemName);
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
          );
        },
      ),
    );
  }
}
