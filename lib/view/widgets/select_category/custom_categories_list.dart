import 'package:csm_app/view/widgets/my_divider.dart';
import 'package:flutter/material.dart';
import 'custom_list_tile.dart';

class CustomCategoriesList extends StatelessWidget {
  const CustomCategoriesList({
    super.key,
    required this.itemCount,
    required this.itemsStrings,
    required this.onTab,
  });

  final int itemCount;

  final List<String> itemsStrings;
  final void Function()? onTab;
  @override
  Widget build(BuildContext context) {
    return ListView.separated(
      itemCount: itemCount, // length of categories
      scrollDirection: Axis.vertical,
      itemBuilder: (context, index) {
        return CustomListTile(
          itemTitle: itemsStrings[index],
          onTab: onTab,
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

/*
setState(() {
              selectedCategory = widget.itemsStrings[index];
            });
            Get.toNamed(AppRoutes.selectSubCategoryRoute);
*/