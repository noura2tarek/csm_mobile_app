import 'package:flutter/material.dart';

class CustomListTile extends StatelessWidget {
  CustomListTile({
    super.key,
    required this.onTab,
    required this.itemTitle,
    this.leadingIcon,
  });

// Icon( Icons.miscellaneous_services)
  final void Function()? onTab;
  final String itemTitle;
  final Widget? leadingIcon;

  @override
  Widget build(BuildContext context) {
    return ListTile(
      // get sub categories method from database according to category id we tab on
      onTap: onTab,
      title: Text(
        itemTitle,
        style: Theme.of(context).textTheme.bodyLarge!.copyWith(fontSize: 18.0),
      ),
      // category name
      leading: leadingIcon,
      trailing: const Icon(
        Icons.arrow_forward_ios,
        size: 20.0,
      ),
    );
  }
}
