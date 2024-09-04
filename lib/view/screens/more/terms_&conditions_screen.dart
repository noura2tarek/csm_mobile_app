import 'package:csm_app/view/widgets/custom_appBar.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../controllers/terms_conditions_controller.dart';

class TermsAndConditions extends StatelessWidget {
  const TermsAndConditions({super.key});

  @override
  Widget build(BuildContext context) {
    
    return Scaffold(
      appBar:  CustomAppBar(
        title: '75'.tr,
      ),
      body: Padding(
        padding: const EdgeInsets.all(18.0),
        child: ListView(
          children: [
            Text(
              '75'.tr,
              style: Theme.of(context).textTheme.titleLarge,
            ),
            const SizedBox(height: 5.0),
            GetBuilder<TermsAndConditionsControllerImp>(
              builder: (controller) => Text(
                textDirection: TextDirection.ltr,
                (controller.termsData?.content != null)
                    ? "${controller.termsData?.content}."
                    : "Empty Terms data",

                style: Theme.of(context).textTheme.bodyLarge,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
