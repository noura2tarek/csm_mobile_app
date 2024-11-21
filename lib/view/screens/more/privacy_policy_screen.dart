import 'package:conditional_builder_null_safety/conditional_builder_null_safety.dart';
import 'package:csm_app/view/widgets/custom_appbar.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:url_launcher/url_launcher.dart';
import '../../../controllers/privacy_controller.dart';
import '../../../core/utils/app_colors.dart';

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
            List<String>? data = [];
            List<String>? detData = [];
            if (controller.privacyData?.content != null) {
              data = controller.privacyData?.content?.split('\n\n');
              detData = data![1].split('.');
            }

            return ConditionalBuilder(
              condition: controller.privacyData?.content != null &&
                  controller.privacyData!.content!.isNotEmpty,
              builder: (context) {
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
                      child: Column(
                        children: [
                          //-- First title --//
                          Text(
                            data![0],
                            style:
                                Theme.of(context).textTheme.bodyLarge?.copyWith(
                                      fontWeight: FontWeight.w500,
                                    ),
                          ),
                          const SizedBox(
                            height: 10.0,
                          ),
                          // we may collect
                          Text(
                            "${detData![0]}.",
                            style:
                                Theme.of(context).textTheme.bodyLarge?.copyWith(
                                      fontWeight: FontWeight.w400,
                                      fontSize: 16.0,
                                    ),
                          ),
                          const SizedBox(
                            height: 5.0,
                          ),
                          //we will collect personal
                          Text(
                            "${detData[1].substring(1)}.",
                            style:
                                Theme.of(context).textTheme.bodyLarge?.copyWith(
                                      fontWeight: FontWeight.w400,
                                      fontSize: 16.0,
                                    ),
                          ),
                          const SizedBox(
                            height: 5.0,
                          ),
                          // this policy govern
                          Text(
                            '${data[2]}.',
                            style:
                                Theme.of(context).textTheme.bodyLarge?.copyWith(
                                      fontWeight: FontWeight.w400,
                                      fontSize: 16.0,
                                    ),
                          ),
                          const SizedBox(
                            height: 5.0,
                          ),
                          // we will not disclose
                          Text(
                            '${data[3].split('.')[0]}.',
                            style:
                                Theme.of(context).textTheme.bodyLarge?.copyWith(
                                      fontWeight: FontWeight.w400,
                                      fontSize: 16.0,
                                    ),
                          ),
                          const SizedBox(
                            height: 5.0,
                          ),
                          //Your personal information may be
                          Text(
                            data[3].split('.')[1].trimLeft(),
                            style:
                                Theme.of(context).textTheme.bodyLarge?.copyWith(
                                      fontWeight: FontWeight.w400,
                                      fontSize: 16.0,
                                    ),
                          ),
                          const SizedBox(
                            height: 5.0,
                          ),
                          // inform our vendors
                          Text(
                            '- ${data[4].split('\n')[0].trimRight()}.',
                            style:
                                Theme.of(context).textTheme.bodyLarge?.copyWith(
                                      fontWeight: FontWeight.w400,
                                      fontSize: 16.0,
                                    ),
                          ),
                          const SizedBox(
                            height: 5.0,
                          ),
                          // inform our vendors 2 - customer profiling
                          Text(
                            '- ${data[4].split('\n')[1].trimRight()}',
                            style:
                                Theme.of(context).textTheme.bodyLarge?.copyWith(
                                      fontWeight: FontWeight.w400,
                                      fontSize: 16.0,
                                    ),
                          ),
                          //-- Second title --//
                          Padding(
                            padding: const EdgeInsets.symmetric(vertical: 10.0),
                            child: Text(
                              data[4].split('\n')[2],
                              textAlign: TextAlign.left,
                              style: Theme.of(context)
                                  .textTheme
                                  .bodyLarge
                                  ?.copyWith(
                                    fontWeight: FontWeight.w500,
                                  ),
                            ),
                          ),
                          const SizedBox(
                            height: 5.0,
                          ),
                          Text(
                            data[5],
                            style:
                                Theme.of(context).textTheme.bodyLarge?.copyWith(
                                      fontWeight: FontWeight.w400,
                                      fontSize: 16.0,
                                    ),
                          ),
                          //-- Third title --//
                          Padding(
                            padding: const EdgeInsets.symmetric(vertical: 10.0),
                            child: Text(
                              data[6],
                              style: Theme.of(context)
                                  .textTheme
                                  .bodyLarge
                                  ?.copyWith(
                                    fontWeight: FontWeight.w500,
                                  ),
                            ),
                          ),
                          Text(
                            data[7],
                            style:
                                Theme.of(context).textTheme.bodyLarge?.copyWith(
                                      fontWeight: FontWeight.w400,
                                      fontSize: 16.0,
                                    ),
                          ),
                          //-- Fourth title --//
                          Padding(
                            padding: const EdgeInsets.symmetric(vertical: 10.0),
                            child: Text(
                              data[8],
                              style: Theme.of(context)
                                  .textTheme
                                  .bodyLarge
                                  ?.copyWith(
                                    fontWeight: FontWeight.w500,
                                  ),
                            ),
                          ),
                          Text(
                            '${data[9].split('. ')[0]}.',
                            style:
                                Theme.of(context).textTheme.bodyLarge?.copyWith(
                                      fontWeight: FontWeight.w400,
                                      fontSize: 16.0,
                                    ),
                          ),
                          const SizedBox(
                            height: 5.0,
                          ),
                          Text(
                            (data[9].split('. ')[1].trim().substring(0, 117)),
                            style:
                                Theme.of(context).textTheme.bodyLarge?.copyWith(
                                      fontWeight: FontWeight.w400,
                                      fontSize: 16.0,
                                    ),
                          ),
                          SizedBox(
                            height: 37.0,
                            child: TextButton(
                              onPressed: () async {
                                final email = Uri(
                                  scheme: 'mailto',
                                  path: 'privacy.policy@automateitb.com',
                                  query: 'subject=Hello&body=Test',
                                );
                                await launchUrl(email);
                              },
                              child: Text(
                                (data[9].split('. ')[1].substring(118)),
                                textAlign: TextAlign.left,
                                style: Theme.of(context)
                                    .textTheme
                                    .bodyLarge
                                    ?.copyWith(
                                      fontWeight: FontWeight.w400,
                                      fontSize: 16.0,
                                      color: AppColors.primaryColor
                                          .withOpacity(0.8),
                                      decoration: TextDecoration.underline,
                                    ),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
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
