import 'package:conditional_builder_null_safety/conditional_builder_null_safety.dart';
import 'package:csm_app/view/widgets/custom_appbar.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../controllers/privacy_controller.dart';

class PrivacyPolicy extends StatelessWidget {
  const PrivacyPolicy({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBar(
        title: '76'.tr,
      ),
      body: Padding(
        padding: const EdgeInsetsDirectional.all(18.0),
        child: GetBuilder<PrivacyPolicyControllerImp>(
          builder: (controller) {
            String data = '';
            if (controller.privacyData?.content != null) {
              //data = controller.privacyData?.content?.split('\n\n');
              data = controller.privacyData?.content ?? "";
            }

            return ConditionalBuilder(
              condition: data.isNotEmpty || controller.isLoading,
              builder: (context) {
                if (controller.isLoading) {
                  return Center(
                    child: CircularProgressIndicator(),
                  );
                } else {
                  return ListView(
                    children: [
                      Text(
                        '76'.tr.toUpperCase(),
                        style: Theme.of(context).textTheme.titleLarge,
                      ),
                      const SizedBox(
                        height: 20.0,
                      ),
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
