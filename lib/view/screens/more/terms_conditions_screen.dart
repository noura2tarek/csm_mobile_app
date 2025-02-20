import 'package:conditional_builder_null_safety/conditional_builder_null_safety.dart';
import 'package:csm_app/view/widgets/custom_appbar.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../controllers/terms_conditions_controller.dart';

class TermsAndConditions extends StatelessWidget {
  const TermsAndConditions({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBar(
        title: '75'.tr,
      ),
      body: Padding(
        padding: const EdgeInsetsDirectional.all(18.0),
        child: GetBuilder<TermsAndConditionsControllerImp>(
          builder: (controller) {
            String data = '';
            if (controller.termsData?.content != null) {
              data = controller.termsData?.content ?? "";
            }

            return ConditionalBuilder(
              condition: data.isNotEmpty || controller.isLoading,
              builder: (context) {
                if (controller.isLoading) {
                  return const Center(
                    child: CircularProgressIndicator(),
                  );
                } else {
                  return ListView(
                    children: [
                      Directionality(
                        textDirection: TextDirection.ltr,
                        child: Text(
                          data,
                          style:
                              Theme.of(context).textTheme.bodyLarge?.copyWith(
                                    fontWeight: FontWeight.w500,
                                  ),
                        ),
                      ),
                    ],
                  );
                }
              },
              fallback: (context) => Center(child: Text('170'.tr)),
            );
          },
        ),
      ),
    );
  }
}
