import 'package:csm_app/core/utils/app_strings_en.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../../../core/utils/app_routes.dart';
import '../../../../widgets/select_category/custom_categories_scaffold.dart';

class SelectSubCategoryScreen extends StatelessWidget {
  SelectSubCategoryScreen({super.key});

  // these list from database stay english
  final List<String> subCategories = [
    AppStringsEn.networkAndSecurity,
    AppStringsEn.businessApplications,
    AppStringsEn.software,
  ];

  @override
  Widget build(BuildContext context) {
    return CustomCategoriesScaffold(
      pageTitle: "64".tr,
      itemTitle: subCategories,
      itemCount: subCategories.length,
      // make it dynamic according to categories
      onTab: () {
        // nav to select incident issue or select category item
        //Get.toNamed(AppRoutes.selectIncidentIssueRoute);
        Get.toNamed(AppRoutes.selectCategoryItemRoute);
      },
    );
  }
}
