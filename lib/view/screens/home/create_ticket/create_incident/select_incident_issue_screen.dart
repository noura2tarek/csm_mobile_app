import 'package:conditional_builder_null_safety/conditional_builder_null_safety.dart';
import 'package:csm_app/controllers/issue_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:skeletonizer/skeletonizer.dart';
import '../../../../../controllers/category/sub_category_controller.dart';
import '../../../../../data/data_source/static/lists/lists.dart';
import '../../../../../data/models/item_model.dart';
import '../../../../widgets/custom_appbar.dart';
import '../../../../widgets/my_divider.dart';
import '../../../../widgets/select_category/custom_list_tile.dart';

class SelectIncidentIssue extends StatelessWidget {
  const SelectIncidentIssue({super.key});

  @override
  Widget build(BuildContext context) {
    IssueControllerImp issueController = Get.find<IssueControllerImp>();

    return Scaffold(
      appBar: CustomAppBar(
        title: '65'.tr,
      ),
      body: GetBuilder<SubCategoryControllerImp>(builder: (controller) {
        List<ItemData> issuesList = [];
        if (controller.itemsList.isNotEmpty) {
          issuesList = controller.itemsList;
        }
        return ConditionalBuilder(
          condition: issuesList.isNotEmpty || controller.isLoading,
          builder: (context) => Padding(
            padding: const EdgeInsetsDirectional.only(top: 8.0),
            /*----------- Issues list of sub category ----------*/
            child: Skeletonizer(
              enabled: controller.isLoading,
              child: IssuesList(
                issuesList: controller.isLoading ? dummyItems : issuesList,
                issueController: issueController,
              ),
            ),
          ),
          fallback: (context) {
            return Center(
              child: Text(
                '147'.tr,
                style: Theme.of(context).textTheme.bodyMedium,
              ),
            );
          },
        );
      }),
    );
  }
}

/*-------------- Issues List widget ------------*/
class IssuesList extends StatelessWidget {
  const IssuesList({
    super.key,
    required this.issuesList,
    required this.issueController,
  });

  final List<ItemData> issuesList;
  final IssueControllerImp issueController;

  @override
  Widget build(BuildContext context) {
    return ListView.separated(
      itemCount: issuesList.length,
      scrollDirection: Axis.vertical,
      itemBuilder: (context, index) {
        /*-------- Issue card  -------*/
        return CustomListTile(
          leadingIcon: null,
          isTrailing: false,
          itemTitle: issuesList[index].catalogItemName ?? "NA",
          onTab: () {
            issueController.continueMethod(
                issueId: issuesList[index].id,
                issueName: issuesList[index].catalogItemName ?? "");
          },
        );
      },
      separatorBuilder: (context, index) {
        return const MyDivider(
          horizontalPadding: 0.0,
        );
      },
    );
  }
}
