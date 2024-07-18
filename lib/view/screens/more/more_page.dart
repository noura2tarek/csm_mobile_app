import 'package:csm_app/core/localization/locale_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../controllers/auth/login_controller.dart';
import '../../../core/utils/app_routes.dart';
import '../../widgets/myDivider.dart';
import '../../widgets/select_category/custom_list_tile.dart';

class MoreScreen extends StatelessWidget {
  MoreScreen({
    super.key,
  });

   List<String> strings = [
    '74'.tr,
    '75'.tr,
    '76'.tr,
    '77'.tr,
    '78'.tr,
  ];

   List<IconData> icons = [
    Icons.email_outlined,
    Icons.rule,
    Icons.policy_outlined,
    Icons.settings_outlined,
    Icons.logout_outlined,
  ];

  @override
  Widget build(BuildContext context) {
    LoginControllerImp controller = Get.find();
    List<void Function()?> functions = [
      () {},
      () {},
      () {},
      () {
        Get.toNamed(AppRoutes.settingsRoute);
      },
      () {
        controller.logOut();
      }
    ];
    return Padding(
      padding: const EdgeInsetsDirectional.all(5.0),
      child: GetBuilder<LocaleController>(
        builder: (controller) {
          return  ListView.separated(
            itemCount: strings.length, // length of categories
            scrollDirection: Axis.vertical,
            itemBuilder: (context, index) {
              return CustomListTile(
                // textStyle: Theme.of(context).textTheme.bodyMedium!.copyWith(fontSize: 16.0),
                leadingIcon: icons[index],
                itemTitle: strings[index],
                onTab: functions[index],
              );
            },
            separatorBuilder: (context, index) {
              return const MyDivider(
                horizontalPadding: 0.0,
              );
            },
          );
        },
      ),
    );
  }
}
