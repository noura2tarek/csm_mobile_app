import 'package:csm_app/controllers/choose_ticket_type_controller.dart';
import 'package:csm_app/core/utils/app_colors.dart';
import 'package:csm_app/view/widgets/custom_button.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../../core/utils/app_images.dart';
import '../../../widgets/create_ticket/choose_ticket_container.dart';
import '../../../widgets/custom_appBar.dart';

class ChooseTicketTypeScreen extends StatelessWidget {
  const ChooseTicketTypeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    ChooseTicketTypeControllerImp controller =
        Get.put(ChooseTicketTypeControllerImp(), permanent: true);
    return Scaffold(
      appBar: CustomAppBar(
        title: '28'.tr,
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 40.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              '29'.tr,
              style: Theme.of(context)
                  .textTheme
                  .bodyLarge!
                  .copyWith(fontSize: 18.0),
            ),
            const SizedBox(
              height: 25.0,
            ),
            /*-------- Choose ticket row -------*/
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                /*-------- request ticket container -------*/
                GetBuilder<ChooseTicketTypeControllerImp>(
                  builder: (controller) => Flexible(
                    child: ChooseTicketContainer(
                      text: '30'.tr,
                      imageLink: Assets.imagesRequestIcon,
                      textColor: controller.request
                          ? AppColors.white
                          : AppColors.black,
                      containerColor: controller.request
                          ? AppColors.primaryColor.withOpacity(0.5)
                          : AppColors.white,
                      onTab: () {
                        controller.onContainerTab();
                      },
                    ),
                  ),
                ),
                const SizedBox(
                  width: 16.0,
                ),
                /*-------- incident ticket container -------*/
                GetBuilder<ChooseTicketTypeControllerImp>(
                  builder: (controller) => Flexible(
                    child: ChooseTicketContainer(
                      text: '31'.tr,
                      textColor: controller.request
                          ? AppColors.black
                          : AppColors.white,
                      imageLink: Assets.imagesIncidentIcon,
                      containerColor: controller.request
                          ? AppColors.white
                          : AppColors.primaryColor.withOpacity(0.5),
                      onTab: () {
                        controller.onContainerTab();
                      },
                    ),
                  ),
                ),
              ],
            ),
            const Spacer(),
            CustomButton(
              buttonText: '83'.tr,
              onPressed: () {
                controller.goToSelectCategory();
              },
              borderRadius: 29.0,
              height: 46.0,
            ),
          ],
        ),
      ),
    );
  }
}
