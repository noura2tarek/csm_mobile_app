import 'package:csm_app/controllers/contact_controller.dart';
import 'package:csm_app/view/widgets/custom_appBar.dart';
import 'package:csm_app/view/widgets/myDivider.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:url_launcher/url_launcher_string.dart';
import '../../../core/utils/app_colors.dart';

class ContactScreen extends StatelessWidget {
  const ContactScreen({super.key});

  @override
  Widget build(BuildContext context) {
    //ContactControllerImp controller = Get.find();
    return Scaffold(
      appBar: CustomAppBar(
        title: '74'.tr,
      ),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.start,
          children: [
            const SizedBox(height: 10.0),
            Text(
              'Contact Info',
              style: Theme.of(context).textTheme.bodyLarge!.copyWith(
                    color: AppColors.black,
                    fontSize: 20,
                    fontWeight: FontWeight.w600,
                  ),
            ),
            const SizedBox(height: 50.0),
            Text(
              'Call Us',
              style: Theme.of(context).textTheme.bodyLarge!.copyWith(
                    fontWeight: FontWeight.w500,
                    color: AppColors.primaryColor,
                    fontSize: 18,
                  ),
            ),
            const SizedBox(height: 10.0),
            // Mobile row
            Padding(
              padding: const EdgeInsetsDirectional.symmetric(horizontal: 10.0),
              child: InkWell(
                onTap: () async {
                  // use phone from controller
                  //${controller.contactData?.phone}
                  await launchUrlString("tel://01548587416");
                },
                child: Padding(
                  padding: const EdgeInsetsDirectional.all(8.0),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Mobile',
                            style: Theme.of(context)
                                .textTheme
                                .bodyMedium!
                                .copyWith(
                                    fontWeight: FontWeight.w500,
                                    color: AppColors.black),
                          ),
                          GetBuilder<ContactControllerImp>(
                            builder: (controller) => Text(
                              controller.contactData?.phone ?? "+0201548587416",
                              style: Theme.of(context)
                                  .textTheme
                                  .bodySmall!
                                  .copyWith(color: AppColors.grey2),
                            ),
                          ),
                        ],
                      ),
                      const Icon(
                        Icons.phone_outlined,
                        color: AppColors.primaryColor,
                      ),
                    ],
                  ),
                ),
              ),
            ),
            const Padding(
              padding: EdgeInsetsDirectional.symmetric(vertical: 10.0),
              child: MyDivider(
                horizontalPadding: 0.0,
              ),
            ),
            Text(
              'Email Us',
              style: Theme.of(context).textTheme.bodyLarge!.copyWith(
                    fontWeight: FontWeight.w500,
                    color: AppColors.primaryColor,
                    fontSize: 18,
                  ),
            ),
            const SizedBox(height: 10.0),
            // message with email row
            Padding(
              padding: const EdgeInsetsDirectional.symmetric(horizontal: 10.0),
              child: InkWell(
                onTap: () async {
                  // use email from controller
                  //${controller.contactData?.email}
                  final email = Uri(
                    scheme: 'mailto',
                    path: 'codoweb.tech@gmail.com',
                    query: 'subject=Hello&body=Test',
                  );
                  await launchUrl(email);
                },
                child: Padding(
                  padding: const EdgeInsetsDirectional.all(8.0),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Email',
                            style: Theme.of(context)
                                .textTheme
                                .bodyMedium!
                                .copyWith(
                                    fontWeight: FontWeight.w500,
                                    color: AppColors.black),
                          ),
                          GetBuilder<ContactControllerImp>(
                            builder: (controller) => Text(
                              controller.contactData?.email ??
                                  "codoweb.tech@gmail.com",
                              style: Theme.of(context)
                                  .textTheme
                                  .bodySmall!
                                  .copyWith(color: AppColors.grey2),
                            ),
                          ),
                        ],
                      ),
                      const Icon(
                        Icons.email_outlined,
                        color: AppColors.primaryColor,
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
