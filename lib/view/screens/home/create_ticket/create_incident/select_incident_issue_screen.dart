import 'package:csm_app/core/utils/app_routes.dart';
import 'package:csm_app/view/widgets/select_category/custom_categories_scaffold.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../../../core/utils/app_strings_en.dart';

class SelectIncidentIssue extends StatelessWidget {
   SelectIncidentIssue({super.key});
   // this list from database
    final List<String> issues =[
    AppStringsEn.networkDown,
    AppStringsEn.networkPerformanceIssue,
  ];

  @override
  Widget build(BuildContext context) {
    return CustomCategoriesScaffold(
      pageTitle: '65'.tr,
      itemsStrings: issues,
      itemCount: issues.length,
      onTab: () {
        // nav to create incident details page
        Get.toNamed(AppRoutes.createIncidentDetailsRoute);

      },
    );
  }
}
