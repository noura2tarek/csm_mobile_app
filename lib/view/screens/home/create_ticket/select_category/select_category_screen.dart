import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../../../core/utils/app_routes.dart';
import '../../../../../core/utils/app_strings_en.dart';
import '../../../../widgets/select_category/custom_categories_scaffold.dart';

// make it with Getx Controller
class SelectCategoryScreen extends StatefulWidget {
  const SelectCategoryScreen({super.key});

  @override
  State<SelectCategoryScreen> createState() => _SelectCategoryScreenState();
}

class _SelectCategoryScreenState extends State<SelectCategoryScreen> {
  // these list will get from database
  final List<String> _categories = [
    AppStringsEn.itServices,
    AppStringsEn.hrService,
    AppStringsEn.financeService,
  ];

  String? selectedCategory;

  @override
  Widget build(BuildContext context) {
    return CustomCategoriesScaffold(
      pageTitle: "64".tr,
      itemTitle: _categories,
      itemCount: _categories.length, // make it dynamic according to categories
      onTab: () {
        // nav to sub Category screen
        Get.toNamed(AppRoutes.selectSubCategoryRoute);
      },
    );
  }

  // void saveCategory(String category) {
  //   setState(() {
  //     selectedCategory = category;
  //   });
  // }
}

enum Category {
  ItServices,
  HRService,
  FinanceService,
}

final categoryIcons = {
  Category.ItServices: Icons.lunch_dining_outlined,
  Category.HRService: Icons.work_outline,
  Category.FinanceService: Icons.travel_explore_outlined,
};
