import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../controllers/auth/login_controller.dart';
import '../../../core/utils/app_routes.dart';
import '../../widgets/my_divider.dart';
import '../../widgets/select_category/custom_list_tile.dart';

class MoreScreen extends StatelessWidget {
  MoreScreen({
    super.key,
  });

  final List<IconData> icons = [
    Icons.email_outlined,
    Icons.rule,
    Icons.policy_outlined,
    Icons.settings_outlined,
    Icons.logout_outlined,
  ];

  @override
  Widget build(BuildContext context) {
    LoginControllerImp controller = Get.put((LoginControllerImp()));
    List<String> strings = [
      '74'.tr,
      '75'.tr,
      '76'.tr,
      '77'.tr,
      '78'.tr,
    ];
    List<void Function()?> functions = [
      () {
        Get.toNamed(AppRoutes.contactRoute);
      },
      () {
        Get.toNamed(AppRoutes.termsRoute);
      },
      () {
        Get.toNamed(AppRoutes.privacyRoute);
      },
      () {
        Get.toNamed(AppRoutes.settingsRoute);
      },
      () {
        controller.logOut();
      }
    ];
    return Padding(
      padding: const EdgeInsetsDirectional.symmetric(
          horizontal: 5.0, vertical: 18.0),
      // Options list
      child: ListView.separated(
        itemCount: strings.length,
        scrollDirection: Axis.vertical,
        itemBuilder: (context, index) {
          return CustomListTile(
            // textStyle: Theme.of(context).textTheme.bodyMedium!.copyWith(fontSize: 16.0),
            leadingIcon: Icon(icons[index]),
            itemTitle: strings[index],
            onTab: functions[index],
          );
        },
        separatorBuilder: (context, index) {
          return const MyDivider(
            horizontalPadding: 0.0,
          );
        },
      ),
    );
  }
}
