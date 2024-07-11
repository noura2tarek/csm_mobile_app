import 'package:flutter/material.dart';
import '../../../core/utils/app_styles.dart';

class CustomListTile extends StatelessWidget {
  const CustomListTile({
    super.key,
    required this.onTab,
    required this.itemTitle,
  });

  final void Function()? onTab;
  final String itemTitle;

  @override
  Widget build(BuildContext context) {
    return ListTile(
      // get sub categories method from database according to category id we tab on
      onTap: onTab,
      title: Text(
        itemTitle,
        style: AppStyles.poppinsRegularStyle18(fontWeight: FontWeight.w400),
      ),
      // category name
      leading: const Icon(Icons.miscellaneous_services),
      trailing: const Icon(Icons.arrow_forward_ios),
    );
  }
}
