import 'package:flutter/material.dart';

class CustomListTile extends StatelessWidget {
  const CustomListTile({
    super.key,
    required this.onTab,
    required this.itemTitle,
    this.leadingIcon,
    this.isTrailing = true,
  });

  final void Function()? onTab;
  final String itemTitle;
  final Widget? leadingIcon;
  final bool isTrailing;

  @override
  Widget build(BuildContext context) {
    // change directionality  if response language changed
    return ListTile(
      onTap: onTab,
      title: Text(
        itemTitle,
        style: Theme.of(context).textTheme.bodyLarge!.copyWith(fontSize: 18.0),
      ),
      // category name
      leading: leadingIcon,
      trailing: isTrailing
          ? const Icon(
              Icons.arrow_forward_ios,
              size: 20.0,
            )
          : null,
    );
  }
}
