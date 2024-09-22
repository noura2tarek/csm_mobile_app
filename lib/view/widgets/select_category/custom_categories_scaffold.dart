import 'package:flutter/material.dart';
import '../custom_appbar.dart';
import '../my_divider.dart';
import 'custom_list_tile.dart';

class CustomCategoriesScaffold extends StatelessWidget {
  const CustomCategoriesScaffold({
    super.key,
    required this.itemCount,
    required this.itemsStrings,
    required this.pageTitle,
    required this.onTab,
  });

  final int itemCount;
  final List<String> itemsStrings;
  final String pageTitle;
  final void Function()? onTab;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBar(
        title: pageTitle,
      ),
      body: Padding(
        padding: const EdgeInsetsDirectional.only(top: 8.0),
        child: ListView.separated(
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
        ),
      ),
    );
  }
}
