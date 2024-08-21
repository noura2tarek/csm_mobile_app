import 'package:contactus/contactus.dart';
import 'package:csm_app/view/widgets/custom_appBar.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../controllers/contact_controller.dart';
import '../../../core/utils/app_colors.dart';

class ContactScreen extends StatelessWidget {
  const ContactScreen({super.key});

  @override
  Widget build(BuildContext context) {
    Get.put(ContactControllerImp(), permanent: true);
    return Scaffold(
      appBar: CustomAppBar(
        title: '74'.tr,
      ),
      body: Padding(
        padding: const EdgeInsets.all(5.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            GetBuilder<ContactControllerImp>(
              builder: (controller) => ContactUs(
                phoneNumberText: '105'.tr,
                emailText: '106'.tr,
                email: "${controller.contactData?.email}",
                companyName: 'AITB',
                // ask for this
                phoneNumber: "${controller.contactData?.phone}",
                dividerThickness: 0,
                dividerColor: AppColors.grey,
                textColor: AppColors.black,
                cardColor: AppColors.white,
                companyColor: AppColors.black,
                taglineColor: AppColors.black,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
