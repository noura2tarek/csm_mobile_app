import 'package:csm_app/controllers/choose_ticket_type_controller.dart';
import 'package:csm_app/core/utils/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../../core/utils/app_images.dart';
import '../../../widgets/choose_ticket_type/continue_button.dart';
import '../../../widgets/choose_ticket_type/choose_ticket_container.dart';
import '../../../widgets/custom_appbar.dart';

class ChooseTicketTypeScreen extends StatelessWidget {
  const ChooseTicketTypeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    ChooseTicketTypeControllerImp controller = Get.find();
    return Scaffold(
      appBar: CustomAppBar(
        title: '28'.tr,
      ),
      body: PopScope(
        onPopInvokedWithResult: (didPop, result) =>
            controller.onPopInvoked(didPop, result),
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 40.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                '29'.tr,
                style: Theme.of(context)
                    .textTheme
                    .bodyLarge!
                    .copyWith(fontSize: 19.0),
              ),
              const SizedBox(
                height: 40.0,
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
                        textColor: controller.request == null
                            ? AppColors.black
                            : controller.request == true
                                ? AppColors.white
                                : AppColors.black,
                        containerColor: controller.request == null
                            ? AppColors.white
                            : controller.request == true
                                ? AppColors.primaryColor.withOpacity(0.5)
                                : AppColors.white,
                        onTab: () {
                          controller.onContainerTab(identifier: 'request');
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
                        textColor: controller.request == null
                            ? AppColors.black
                            : controller.request == true
                                ? AppColors.black
                                : AppColors.white,
                        imageLink: Assets.imagesIncidentIcon,
                        containerColor: controller.request == null
                            ? AppColors.white
                            : controller.request == true
                                ? AppColors.white
                                : AppColors.primaryColor.withOpacity(0.5),
                        onTab: () {
                          controller.onContainerTab(identifier: 'incident');
                        },
                      ),
                    ),
                  ),
                ],
              ),
              const Spacer(),
              /*---------- Continue Button  --------*/
              ContinueButton(
                onPressed: () {
                  controller.goToSelectCategory();
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}
