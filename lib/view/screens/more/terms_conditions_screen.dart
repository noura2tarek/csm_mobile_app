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
            List<String>? data = [];
            if (controller.termsData?.content != null &&
                controller.termsData!.content!.isNotEmpty) {
              data = controller.termsData?.content?.split('\n\n');
            }
            return ConditionalBuilder(
              condition: controller.termsData?.content != null &&
                  controller.termsData!.content!.isNotEmpty,
              builder: (context) {
                return Directionality(
                  textDirection: TextDirection.ltr,
                  child: ListView(
                    children: [
                      Text(
                        data![0],
                        textAlign: TextAlign.center,
                        style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                              fontWeight: FontWeight.w500,
                            ),
                      ),
                      const SizedBox(
                        height: 10.0,
                      ),
                      Text(
                        data[1],
                        style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                              fontWeight: FontWeight.w400,
                              fontSize: 16.0,
                            ),
                      ),
                      const SizedBox(
                        height: 5.0,
                      ),
                      Text(
                        data[2],
                        style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                              fontWeight: FontWeight.w400,
                              fontSize: 16.0,
                            ),
                      ),
                      const SizedBox(
                        height: 5.0,
                      ),
                      //data[3]
                      Text(
                        "${data[3].split('.')[0]}.${data[3].split('.')[1]}.",
                        style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                              fontWeight: FontWeight.w400,
                              fontSize: 16.0,
                            ),
                      ),
                      const SizedBox(
                        height: 5.0,
                      ),
                      Text(
                        "${data[3].split('.')[2].substring(1)}.",
                        style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                              fontWeight: FontWeight.w400,
                              fontSize: 16.0,
                            ),
                      ),
                      //-- Second title --//
                      Padding(
                        padding: const EdgeInsets.symmetric(vertical: 10.0),
                        child: Text(
                          data[4],
                          textAlign: TextAlign.center,
                          style:
                              Theme.of(context).textTheme.bodyLarge?.copyWith(
                                    fontWeight: FontWeight.w500,
                                  ),
                        ),
                      ),
                      Text(
                        "${data[5]}.",
                        style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                              fontWeight: FontWeight.w400,
                              fontSize: 16.0,
                            ),
                      ),
                      //-- Third title --//
                      Padding(
                        padding: const EdgeInsets.symmetric(vertical: 10.0),
                        child: Text(
                          data[6],
                          textAlign: TextAlign.center,
                          style:
                              Theme.of(context).textTheme.bodyLarge?.copyWith(
                                    fontWeight: FontWeight.w500,
                                  ),
                        ),
                      ),
                      Text(
                        (data[7]),
                        style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                              fontWeight: FontWeight.w400,
                              fontSize: 16.0,
                            ),
                      ),
                      //-- Fourth title --//
                      Padding(
                        padding: const EdgeInsets.symmetric(vertical: 10.0),
                        child: Text(
                          data[8].trim(),
                          style:
                              Theme.of(context).textTheme.bodyLarge?.copyWith(
                                    fontWeight: FontWeight.w500,
                                  ),
                        ),
                      ),
                      Text(
                        data[9],
                        style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                              fontWeight: FontWeight.w400,
                              fontSize: 16.0,
                            ),
                      ),
                      //-- Fifth title --//
                      Padding(
                        padding: const EdgeInsets.symmetric(vertical: 10.0),
                        child: Text(
                          data[10].trim(),
                          textAlign: TextAlign.center,
                          style:
                              Theme.of(context).textTheme.bodyLarge?.copyWith(
                                    fontWeight: FontWeight.w500,
                                  ),
                        ),
                      ),
                      Text(
                        data[11],
                        style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                              fontWeight: FontWeight.w400,
                              fontSize: 16.0,
                            ),
                      ),
                      //-- Fifth title --//
                      Padding(
                        padding: const EdgeInsets.symmetric(vertical: 10.0),
                        child: Text(
                          data[12],
                          textAlign: TextAlign.center,
                          style:
                              Theme.of(context).textTheme.bodyLarge?.copyWith(
                                    fontWeight: FontWeight.w500,
                                  ),
                        ),
                      ),
                      Text(
                        data[13],
                        style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                              fontWeight: FontWeight.w400,
                              fontSize: 16.0,
                            ),
                      ),
                    ],
                  ),
                );
              },
              fallback: (context) => const Center(child: Text("No Data found")),
            );
          },
        ),
      ),
    );
  }
}
