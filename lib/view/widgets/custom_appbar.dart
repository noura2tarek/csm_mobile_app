import 'package:flutter/material.dart';
import 'package:get/get.dart';

class CustomAppBar extends StatelessWidget implements PreferredSizeWidget {
  const CustomAppBar({
    super.key,
    required this.title,
    this.actions,
    this.bottom,
    this.leadingVisibility = true,
  });

  final String title;
  final List<Widget>? actions;
  final bool leadingVisibility;
  final PreferredSizeWidget? bottom;

  @override
  Widget build(BuildContext context) {
    return AppBar(
      title: Text(
        title,
      ),
      leading: leadingVisibility
          ? IconButton(
              icon: const Icon(
                Icons.arrow_back_ios,
                size: 18.0,
              ),
              onPressed: () {
                Get.back();
              },
            )
          : null,
      actions: actions,
      bottom: bottom,
    );
  }

  @override
  Size get preferredSize => const Size.fromHeight(61.0);
}
