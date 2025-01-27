import 'package:csm_app/view/widgets/custom_network_image.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../controllers/home/home_layout_controller.dart';
import '../../../core/utils/app_colors.dart';
import '../../../core/utils/app_images.dart';
import '../../../data/data_source/static/lists/lists.dart';
import '../../../data/data_source/static/values/values.dart';

class HomeLayout extends StatelessWidget {
  const HomeLayout({super.key});

  @override
  Widget build(BuildContext context) {
    HomeLayoutControllerImp hController = Get.find<HomeLayoutControllerImp>();
    return Scaffold(
      appBar: AppBar(
        //-- User name --//
        title: GetBuilder<HomeLayoutControllerImp>(
          builder: (controller) => Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                '9'.tr,
              ),
              Text(userName.isNotEmpty
                  ? userName
                  : controller.customerInfoModel?.data?.firstName ??
                      "         "),
            ],
          ),
        ),
        //-- Chat Icon --//
        leading: Padding(
          padding: const EdgeInsetsDirectional.only(start: 18.0, top: 3.0),
          child: Container(),
        ),

        // leading: Padding(
        //   padding: const EdgeInsetsDirectional.only(start: 18.0, top: 3.0),
        //   child: IconButton(
        //     iconSize: 29.0,
        //     tooltip: '178'.tr,
        //     onPressed: () {
        //       //hController.goToChatPage();
        //     },
        //     icon: Image.asset(
        //       Assets.imagesChat,
        //       width: 23.8,
        //       height: 22.3,
        //       //fit: BoxFit.cover,
        //     ),
        //   ),
        // ),
        actions: [
          // -- User image --//
          GetBuilder<HomeLayoutControllerImp>(
            builder: (controller) {
              String userImage = '';
              userImage = controller.customerInfoModel?.data?.image ?? '';
              return Padding(
                padding: const EdgeInsetsDirectional.only(end: 18.0, top: 4.0),
                child: Container(
                  width: 32.0,
                  height: 32.0,
                  //clipBehavior: Clip.antiAliasWithSaveLayer,
                  decoration: const BoxDecoration(
                    borderRadius: BorderRadius.all(Radius.circular(15.0)),
                  ),
                  child: (userImage.isNotEmpty)
                      ? CustomNetworkImage(
                          imageUrl: userImage,
                        )
                      : Image.asset(Assets.imagesProfileIcon),
                ),
              );
            },
          ),
        ],
        //--------- Search Container----------//
        bottom: PreferredSize(
          preferredSize: const Size(double.infinity, 60.0),
          child: Container(
            color: AppColors.primaryColor,
            alignment: Alignment.center,
            padding: const EdgeInsetsDirectional.symmetric(
              horizontal: 14.0,
              vertical: 14.0,
            ),
            child: GestureDetector(
              onTap: () {
                hController.goToSearchPage();
              },
              //-- Search Container --//
              child: Container(
                padding: const EdgeInsetsDirectional.only(
                    start: 14.0, top: 14.0, bottom: 14.0),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(16.0),
                  color: AppColors.white.withValues(alpha: 0.2),
                ),
                child: Row(
                  children: [
                    Icon(
                      Icons.search,
                      color: AppColors.white,
                    ),
                    const SizedBox(
                      width: 10.0,
                    ),
                    Text(
                      '10'.tr,
                      style: Theme.of(context).textTheme.bodySmall!.copyWith(
                            color: AppColors.white,
                            fontSize: 14.0,
                          ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
      body: GetBuilder<HomeLayoutControllerImp>(
        builder: (controller) => screens[currentIndex],
      ),
      bottomNavigationBar: GetBuilder<HomeLayoutControllerImp>(
        builder: (controller) {
          return AppBottomNavigationBar(
            controller: controller,
          );
        },
      ),
    );
  }
}

///////////////////////////////////////////////////
/*------------ Bottom Navigation Bar ----------*/
class AppBottomNavigationBar extends StatelessWidget {
  const AppBottomNavigationBar({
    super.key,
    required this.controller,
  });

  final HomeLayoutControllerImp controller;

  @override
  Widget build(BuildContext context) {
    return BottomNavigationBar(
      currentIndex: currentIndex,
      onTap: (index) {
        controller.changeBottomIndex(index);
      },
      items: [
        BottomNavigationBarItem(
            tooltip: '23'.tr,
            icon: Icon(
              Icons.home_outlined,
              size: 27.0,
              color:
                  currentIndex == 0 ? AppColors.primaryColor : AppColors.grey2,
            ),
            label: '23'.tr,
        ),
        BottomNavigationBarItem(
          tooltip: '24'.tr,
          icon: Image.asset(
            Assets.imagesAnnouncementIcon,
            filterQuality: FilterQuality.high,
            color: currentIndex == 1 ? AppColors.primaryColor : AppColors.grey2,
          ),
          label: '24'.tr,
        ),
        BottomNavigationBarItem(
          tooltip: '25'.tr,
          icon: Image.asset(
            Assets.imagesOutageIcon,
            color: currentIndex == 2 ? AppColors.primaryColor : AppColors.grey2,
          ),
          label: '25'.tr,
        ),
        // BottomNavigationBarItem(
        //     icon: Image.asset(
        //       Assets.imagesNotifyIcon,
        //       color: currentIndex == 3
        //           ? AppColors.primaryColor
        //           : AppColors.grey2,
        //     ),
        //     label: '26'.tr),
        BottomNavigationBarItem(
          tooltip: '27'.tr,
          icon: Icon(
            Icons.menu,
            color: currentIndex == 3 ? AppColors.primaryColor : AppColors.grey2,
          ),
          label: '27'.tr,
        ),
      ],
    );
  }
}
