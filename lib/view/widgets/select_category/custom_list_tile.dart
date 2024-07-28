import 'package:csm_app/core/utils/app_colors.dart';
import 'package:flutter/material.dart';

class CustomListTile extends StatelessWidget {
   CustomListTile({
    super.key,
    required this.onTab,
    required this.itemTitle, this.leadingIcon = Icons.miscellaneous_services ,
  });

  final void Function()? onTab;
   String itemTitle;
  final IconData? leadingIcon;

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
      leading:  leadingIcon != null? Icon(leadingIcon, color: AppColors.orange,): null,
      trailing: const Icon(Icons.arrow_forward_ios, size: 20.0,),
    );
  }
}
