import 'package:cached_network_image/cached_network_image.dart';
import 'package:conditional_builder_null_safety/conditional_builder_null_safety.dart';
import 'package:csm_app/controllers/category/category_controller.dart';
import 'package:csm_app/data/models/category_model.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import 'package:skeletonizer/skeletonizer.dart';
import '../../../../../core/utils/app_images.dart';
import '../../../../../core/utils/app_routes.dart';
import '../../../../../data/data_source/static/lists/lists.dart';
import '../../../../widgets/custom_appbar.dart';
import '../../../../widgets/my_divider.dart';
import '../../../../widgets/select_category/custom_list_tile.dart';

class SelectCategoryScreen extends StatelessWidget {
  const SelectCategoryScreen({super.key});

  @override
  Widget build(BuildContext context) {
    List<String?> categoriesNames = [];
    return Scaffold(
      appBar: CustomAppBar(
        title: '64'.tr,
      ),
      body: GetBuilder<CategoryControllerImp>(
        builder: (controller) {
          List<CategoryData>? categoriesList = controller.categoriesList ?? [];

          if (categoriesList.isNotEmpty) {
            categoriesNames = [];
            for (var element in categoriesList) {
              categoriesNames.add(element.categoryName);
            }
          }
          return ConditionalBuilder(
            condition: categoriesList.isNotEmpty || controller.isLoading,
            builder: (context) {
              return Padding(
                padding: const EdgeInsetsDirectional.only(top: 8.0),
                child: Skeletonizer(
                  enabled: controller.isLoading,
                  child: CategoriesListWidget(
                    categoriesList:
                        controller.isLoading ? dummyCategories : categoriesList,
                    categoriesNames:
                        controller.isLoading ? dummyNames : categoriesNames,
                    controller: controller,
                  ),
                ),
              );
            },
            fallback: (BuildContext context) {
              return Center(
                child: Text(
                  '145'.tr,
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

/*--------- Categories List Widget ---------*/
class CategoriesListWidget extends StatelessWidget {
  const CategoriesListWidget({
    super.key,
    required this.categoriesList,
    required this.categoriesNames,
    required this.controller,
  });

  final List<CategoryData> categoriesList;
  final List<String?> categoriesNames;
  final CategoryControllerImp controller;

  @override
  Widget build(BuildContext context) {
    return ListView.separated(
      itemCount: categoriesList.length,
      // length of categories
      scrollDirection: Axis.vertical,
      itemBuilder: (context, index) {
        return CustomListTile(
          itemTitle: categoriesNames[index] ?? "NA",
          leadingIcon: (categoriesList[index].categoryIcon != null &&
                  categoriesList[index].categoryIcon!.isNotEmpty)
              ? CachedNetworkImage(
                  height: 33.0,
                  width: 33.0,
                  fit: BoxFit.cover,
                  placeholder: (context, url) => SvgPicture.asset(
                    Assets.loadingPhoto,
                    height: 33.0,
                    width: 33.0,
                  ),
                  imageUrl: categoriesList[index].categoryIcon ?? "",
                )
              : SvgPicture.asset(
                  Assets.noImageFound,
                  height: 33.0,
                  width: 33.0,
                ),
          onTab: () {
            //get sub category of selected category
            if (categoriesList[index].subCategories.isNotEmpty) {
              controller.subCategoriesList =
                  categoriesList[index].subCategories;
            } else {
              controller.subCategoriesList = [];
            }
            controller.selectedCategoryName =
                categoriesList[index].categoryName ?? '';
            controller.selectedCategoryId = categoriesList[index].id ?? '';
            Get.offNamed(AppRoutes.selectSubCategoryRoute, arguments: {
              'sDigitalCategoryId': categoriesList[index].id,
              'sDigitalCategoryName': categoriesList[index].categoryName,
            });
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
