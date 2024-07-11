import 'package:flutter/material.dart';
import '../custom_appBar.dart';
import 'custom_categories_list.dart';

class CustomCategoriesScaffold extends StatelessWidget {
  const CustomCategoriesScaffold({
    super.key,
    required this.itemCount,
    required this.itemTitle,
    required this.pageTitle,
    required this.onTab,
  });

  final int itemCount;
  final List<String> itemTitle;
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
        child: CustomCategoriesList(
          itemCount: itemCount,
          itemTitle: itemTitle,
          onTab: onTab,
        ),
      ),
    );
  }
}
