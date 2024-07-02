import 'package:csm_app/core/utils/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_navigation/get_navigation.dart';
import '../../../../core/utils/app_images.dart';
import '../../../../core/utils/app_strings_en.dart';
import '../../../../core/utils/app_styles.dart';
import '../../../widgets/create_ticket/choose_ticket_container.dart';


// tdo: make it with choose ticket getx controller
class ChooseTicketType extends StatefulWidget {
  const ChooseTicketType({super.key});

  @override
  State<ChooseTicketType> createState() => _ChooseTicketTypeState();
}

class _ChooseTicketTypeState extends State<ChooseTicketType> {
  bool? request;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(AppStringsEn.chooseType),
        leading: IconButton(
          icon: const Icon(
            Icons.arrow_back_ios,
            size: 18.0,
          ),
          onPressed: () {
            Get.back();
          },
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 40.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              AppStringsEn.chooseTicketType,
              style: AppStyles.poppinsRegularStyle18(),
            ),
            const SizedBox(
              height: 15.0,
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                /*-------- request ticket container -------*/
                Flexible(
                  child: ChooseTicketContainer(
                    text:  AppStringsEn.request,
                    imageLink: Assets.imagesRequestIcon,
                    containerColor: (request == null)
                        ? AppColors.white
                        : request! ? AppColors.primaryColor.withOpacity(0.5) : AppColors.white,
                    onTab: (){
                      setState(() {
                        if (request == null) {
                          request = true;
                        } else {
                          request = !request!;
                        }
                        // after that
                        // nav to create request screen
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
                    text:  AppStringsEn.incident,
                    imageLink: Assets.imagesIncidentIcon,
                    containerColor: (request == null)
                        ? AppColors.white
                        : !request! ? AppColors.primaryColor.withOpacity(0.5) : AppColors.white,
                    onTab: (){
                      setState(() {
                        if (request == null) {
                          request = false;
                        } else {
                          request = !request!;
                        }
                        // after that
                        // nav to create incident screen
                      });
                    },
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
