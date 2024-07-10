import 'package:csm_app/core/utils/app_colors.dart';
import 'package:csm_app/view/widgets/custom_button.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../../core/utils/app_images.dart';
import '../../../../core/utils/app_routes.dart';
import '../../../../core/utils/app_styles.dart';
import '../../../widgets/create_ticket/choose_ticket_container.dart';
import '../../../widgets/custom_appBar.dart';

// tdo: make it with choose ticket getx controller
class ChooseTicketTypeScreen extends StatefulWidget {
  const ChooseTicketTypeScreen({super.key});

  @override
  State<ChooseTicketTypeScreen> createState() => _ChooseTicketTypeScreenState();
}

class _ChooseTicketTypeScreenState extends State<ChooseTicketTypeScreen> {
  bool? request;

  @override
  Widget build(BuildContext context) {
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
              style: AppStyles.poppinsRegularStyle18(),
            ),
            const SizedBox(
              height: 15.0,
            ),
            /*-------- Choose ticket row -------*/
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                /*-------- request ticket container -------*/
                Flexible(
                  child: ChooseTicketContainer(
                    text: '30'.tr,
                    imageLink: Assets.imagesRequestIcon,
                    containerColor: (request == null)
                        ? AppColors.white
                        : request!
                            ? AppColors.primaryColor.withOpacity(0.5)
                            : AppColors.white,
                    onTab: () {
                      setState(() {
                        if (request == null) {
                          request = true;
                        } else {
                          request = !request!;
                        }
                      });
                    },
                  ),
                ),
                const SizedBox(
                  width: 16.0,
                ),
                /*-------- incident ticket container -------*/
                Flexible(
                  child: ChooseTicketContainer(
                    text: '31'.tr,
                    imageLink: Assets.imagesIncidentIcon,
                    containerColor: (request == null)
                        ? AppColors.white
                        : !request!
                            ? AppColors.primaryColor.withOpacity(0.5)
                            : AppColors.white,
                    onTab: () {
                      setState(() {
                        if (request == null) {
                          request = false;
                        } else {
                          request = !request!;
                        }
                      });
                    },
                  ),
                ),
              ],
            ),
            const Spacer(),
            CustomButton(
              buttonText: "Continue",
              onPressed: () {
                if(request != null) {
                  // send request variable to method
                  // nav to create request screen
                  Get.toNamed(AppRoutes.selectCategoryRoute);
                }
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
