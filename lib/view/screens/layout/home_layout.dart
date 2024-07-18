import 'package:csm_app/controllers/auth/login_controller.dart';
import 'package:csm_app/controllers/home_layout_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../core/lists/lists.dart';
import '../../../core/utils/app_colors.dart';
import '../../../core/utils/app_images.dart';

class HomeLayout extends StatelessWidget {
  const HomeLayout({super.key});

  @override
  Widget build(BuildContext context) {
    HomeLayoutControllerImp controller =
        Get.put(HomeLayoutControllerImp(), permanent: false);
    Get.put(LoginControllerImp());
    return Scaffold(
      appBar: AppBar(
        // user name
        title: Text(
          '9'.tr,
        ),
        leading: Padding(
          padding: const EdgeInsetsDirectional.only(start: 18.0),
          child: IconButton(
            onPressed: () {
              controller.goToChatPage();
            },
            icon: Image.asset(
              Assets.imagesChat,
              width: 23.0,
              height: 23.0,
            ),
          ),
        ),
        actions: [
          Padding(
            padding: const EdgeInsetsDirectional.only(end: 18.0),
            child: GestureDetector(
              onTap: () {
                // navigate to profile screen
              },
              child: Image.asset(
                Assets.imagesProfileIcon,
                width: 32.0,
                height: 32.0,
              ),
            ),
          ),
        ],
        bottom: PreferredSize(
          preferredSize: const Size(double.infinity, 60.0),
          child: Container(
            color: AppColors.primaryColor,
            alignment: Alignment.center,
            padding: const EdgeInsetsDirectional.symmetric(
                horizontal: 14.0, vertical: 14.0),
            child: GestureDetector(
              onTap: () {
                // nav to search screen
              },
              child: Container(
                padding: const EdgeInsetsDirectional.only(
                    start: 14.0, top: 14.0, bottom: 14.0),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(16.0),
                  color: AppColors.white.withOpacity(0.2),
                ),
                child: Row(
                  children: [
                    Icon(
                      Icons.search,
                      color: AppColors.white.withOpacity(0.7),
                    ),
                    const SizedBox(
                      width: 10.0,
                    ),
                    Text(
                      '10'.tr,
                      style: Theme.of(context).textTheme.bodySmall!.copyWith(
                          color: AppColors.white.withOpacity(0.7),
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
        builder: (controller) => screens[controller.currentIndex],
      ),
      bottomNavigationBar: GetBuilder<HomeLayoutControllerImp>(
        builder: (controller) {
          return BottomNavigationBar(
            currentIndex: controller.currentIndex,
            onTap: (index) {
              controller.changeBottomIndex(index);
            },
            items: [
              BottomNavigationBarItem(
                  icon: Icon(
                    Icons.home_outlined,
                    size: 27.0,
                    color: controller.currentIndex == 0
                        ? AppColors.primaryColor
                        : AppColors.grey2.withOpacity(0.8),
                  ),
                  label: '23'.tr),
              BottomNavigationBarItem(
                  icon: Image.asset(
                    Assets.imagesAnnouncementIcon,
                    filterQuality: FilterQuality.high,
                    color: controller.currentIndex == 1
                        ? AppColors.primaryColor
                        : AppColors.grey2,
                  ),
                  label: '24'.tr),
              BottomNavigationBarItem(
                  icon: Image.asset(
                    Assets.imagesOutageIcon,
                    color: controller.currentIndex == 2
                        ? AppColors.primaryColor
                        : AppColors.grey2,
                  ),
                  label: '25'.tr),
              BottomNavigationBarItem(
                  icon: Image.asset(
                    Assets.imagesNotifyIcon,
                    color: controller.currentIndex == 3
                        ? AppColors.primaryColor
                        : AppColors.grey2,
                  ),
                  label: '26'.tr),
              BottomNavigationBarItem(
                  icon: Icon(
                    Icons.menu,
                    color: controller.currentIndex == 4
                        ? AppColors.primaryColor
                        : AppColors.grey2.withOpacity(0.8),
                  ),
                  label: '27'.tr),
            ],
          );
        },
      ),
    );
  }
}
