import 'package:csm_app/core/localization/locale_controller.dart';
import 'package:csm_app/core/utils/app_colors.dart';
import 'package:csm_app/core/utils/app_strings_en.dart';
import 'package:csm_app/view/widgets/custom_appbar.dart';
import 'package:csm_app/view/widgets/settings/custom_options_column.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../data/data_source/static/lists/lists.dart';

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    LocaleController controller = Get.find<LocaleController>();

    return Scaffold(
      appBar: CustomAppBar(
        title: '77'.tr,
      ),
      body: Padding(
        padding: const EdgeInsetsDirectional.only(bottom: 18.0, start: 18.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            //-- Change language option --//
            CustomOptionColumn(
              dropDownFunction: (value) {
                controller.changeLang(value);
              },
              startPadding: 0.0,
              optionText: '79'.tr,
              answerOptions: languageOptions,
              aValue: controller.languageValue,
            ),
            const SizedBox(
              height: 20.0,
            ),
            //-- About text --//
            Text(
              '80'.tr,
              style: Theme.of(context).textTheme.headlineSmall,
            ),
            const SizedBox(
              height: 10.0,
            ),
            //-- App Name text --//
            Text('81'.tr,
                style: Theme.of(context)
                    .textTheme
                    .bodySmall!
                    .copyWith(fontWeight: FontWeight.w500, fontSize: 14.0,
                ),
            ),
            const SizedBox(
              height: 5.0,
            ),
            // App Name Value //
            Text(
              AppStringsEn.csmAppDetails,
              style: Theme.of(context)
                  .textTheme
                  .bodySmall!
                  .copyWith(fontSize: 14.0, color: AppColors.primaryColor,
              ),
            ),
            const SizedBox(
              height: 10.0,
            ),
            // Version text //
            Text('82'.tr,
                style: Theme.of(context)
                    .textTheme
                    .bodySmall!
                    .copyWith(fontWeight: FontWeight.w500, fontSize: 14.0,
                )),
            const SizedBox(
              height: 5.0,
            ),
            // Version value //
            Text(
              "1.0.0",
              style: Theme.of(context)
                  .textTheme
                  .bodySmall!
                  .copyWith(fontSize: 14.0, color: AppColors.primaryColor),
            ),
          ],
        ),
      ),
    );
  }
}
