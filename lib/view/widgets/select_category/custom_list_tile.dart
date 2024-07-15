import 'package:flutter/material.dart';
import '../../../core/utils/app_styles.dart';

class CustomListTile extends StatelessWidget {
  const CustomListTile({
    super.key,
    required this.onTab,
    required this.itemTitle, this.leadingIcon = Icons.miscellaneous_services, this.textStyle = AppStyles.poppinsRegularStyle18 ,
  });

  final void Function()? onTab;
  final String itemTitle;
  final IconData leadingIcon;
  final TextStyle? textStyle;
  @override
  Widget build(BuildContext context) {
    return ListTile(
      // get sub categories method from database according to category id we tab on
      onTap: onTab,
      title: Text(
        itemTitle,
        style: textStyle,
      ),
      // category name
      leading:  Icon(leadingIcon, textDirection: TextDirection.ltr,),
      trailing: const Icon(Icons.arrow_forward_ios, size: 20.0,),
    );
  }
}
