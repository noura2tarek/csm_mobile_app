import 'package:flutter/material.dart';

class CustomListTile extends StatelessWidget {
  const CustomListTile({
    super.key,
    required this.onTab,
    required this.itemTitle,
    this.leadingIcon,
  });

  final void Function()? onTab;
  final String itemTitle;
  final Widget? leadingIcon;

  @override
  Widget build(BuildContext context) {
    // change directionality  if response language changed
    return Directionality(
      textDirection: TextDirection.ltr,
      child: ListTile(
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
      ),
    );
  }
}
