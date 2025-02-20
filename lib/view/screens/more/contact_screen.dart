import 'package:csm_app/controllers/contact_controller.dart';
import 'package:csm_app/view/widgets/custom_appbar.dart';
import 'package:csm_app/view/widgets/my_divider.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:url_launcher/url_launcher.dart';
import '../../../core/utils/app_colors.dart';

class ContactScreen extends StatelessWidget {
  const ContactScreen({super.key});

  @override
  Widget build(BuildContext context) {
    ContactControllerImp contactController = Get.find<ContactControllerImp>();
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
            //-- Contact info text --//
            Text(
              '126'.tr,
              style: Theme.of(context).textTheme.bodyLarge!.copyWith(
                    color: AppColors.black,
                    fontSize: 20,
                    fontWeight: FontWeight.w600,
                  ),
            ),
            const SizedBox(height: 50.0),
            //--- Call us text ---//
            Text(
              '105'.tr,
              style: Theme.of(context).textTheme.bodyLarge!.copyWith(
                    fontWeight: FontWeight.w500,
                    color: AppColors.primaryColor,
                    fontSize: 18,
                  ),
            ),
            const SizedBox(height: 10.0),
            //-- Mobile contact row --//
            Padding(
              padding: const EdgeInsetsDirectional.symmetric(horizontal: 10.0),
              child: InkWell(
                onTap: () {
                  goToPhoneCaller(
                    contactController.contactData?.phone ?? "",
                  );
                },
                child: Padding(
                  padding: const EdgeInsetsDirectional.all(8.0),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          // -- Mobile text --//
                          Text(
                            '127'.tr,
                            style: Theme.of(context)
                                .textTheme
                                .bodyMedium!
                                .copyWith(
                                  fontWeight: FontWeight.w500,
                                  color: AppColors.black,
                                ),
                          ),
                          // -- Mobile number from database --//
                          GetBuilder<ContactControllerImp>(
                            builder: (controller) {
                              String? phone;
                              if (controller.contactData?.phone == null) {
                                phone = "+201027089615";
                              } else {
                                phone = '+2${controller.contactData?.phone}';
                              }
                              return Text(
                                phone,
                                style: Theme.of(context)
                                    .textTheme
                                    .bodySmall!
                                    .copyWith(color: AppColors.grey2),
                              );
                            },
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
            //--- Email us text ---//
            Text(
              '106'.tr,
              style: Theme.of(context).textTheme.bodyLarge!.copyWith(
                    fontWeight: FontWeight.w500,
                    color: AppColors.primaryColor,
                    fontSize: 18,
                  ),
            ),
            const SizedBox(height: 10.0),
            //-- Message with email row --//
            Padding(
              padding: const EdgeInsetsDirectional.symmetric(horizontal: 10.0),
              child: InkWell(
                onTap: () {
                  goToEmail('${contactController.contactData?.email}');
                },
                child: Padding(
                  padding: const EdgeInsetsDirectional.all(8.0),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          // -- Email text --//
                          Text(
                            '128'.tr,
                            style: Theme.of(context)
                                .textTheme
                                .bodyMedium!
                                .copyWith(
                                    fontWeight: FontWeight.w500,
                                    color: AppColors.black),
                          ),
                          // -- Email value from database --//
                          GetBuilder<ContactControllerImp>(
                            builder: (controller) => Text(
                              controller.contactData?.email ?? "Inf@aitbeg.com",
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

///////////////////////////
//-- Go to phone caller method --//
goToPhoneCaller(String phoneNumber) async {
  final url = Uri(scheme: 'tel', path: phoneNumber);
  if (await canLaunchUrl(url)) {
    await launchUrl(url);
  }
}

//-- Go to Email method --//
goToEmail(String emailA) async {
  final email = Uri(
    scheme: 'mailto',
    path: emailA,
    query: 'subject=Hello&body=Test',
  );
  if (await canLaunchUrl(email)) {
    await launchUrl(email);
  }
}
