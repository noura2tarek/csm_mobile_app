import 'package:csm_app/core/functions/functions.dart';
import 'package:csm_app/view/widgets/custom_appBar.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../controllers/privacy_controller.dart';

class PrivacyPolicy extends StatelessWidget {
  const PrivacyPolicy({super.key});

  @override
  Widget build(BuildContext context) {
    Get.put(PrivacyPolicyControllerImp(), permanent: true);
    return Scaffold(
      appBar: CustomAppBar(
        title: '76'.tr,
      ),
      body: Padding(
        padding: const EdgeInsets.all(18.0),
        child: ListView(
          children: [
            Text(
              '76'.tr.toUpperCase(),
              style: Theme.of(context).textTheme.titleLarge,
            ),
            const SizedBox(
              height: 20.0,
            ),
            GetBuilder<PrivacyPolicyControllerImp>(
              builder: (controller) => Text(
                // edit direction if response language changed
                textDirection: TextDirection.ltr,
                (controller.privacyData?.content != null)
                    ? "${capitalize(controller.privacyData!.content!)}."
                    : "Empty",
                style: Theme.of(context).textTheme.bodyLarge,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
