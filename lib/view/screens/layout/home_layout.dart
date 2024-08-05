import 'package:csm_app/controllers/auth/login_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../controllers/home_layout_controller.dart';
import '../../../core/lists/lists.dart';
import '../../../core/utils/app_colors.dart';
import '../../../core/utils/app_images.dart';
import '../../../core/values/values.dart';

class HomeLayout extends StatelessWidget {
  const HomeLayout({super.key});

  @override
  Widget build(BuildContext context) {
    HomeLayoutControllerImp hController =
        Get.put(HomeLayoutControllerImp(), permanent: true);

    Get.put(LoginControllerImp());
    return Scaffold(
      appBar: AppBar(
        // user name
        title: GetBuilder<HomeLayoutControllerImp>(
          builder: (controller) => Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                '9'.tr,
              ),
              Text(controller.customerInfoModel?.data?.firstName ??
                  "name loading.."),
            ],
          ),
        ),
        leading: Padding(
          padding: const EdgeInsetsDirectional.only(start: 18.0),
          child: IconButton(
            onPressed: () {
              hController.goToChatPage();
            },
            icon: Image.asset(
              Assets.imagesChat,
              width: 23.0,
              height: 23.0,
            ),
          ),
        ),
        actions: [
          GetBuilder<HomeLayoutControllerImp>(
            builder: (controller) => Padding(
              padding: const EdgeInsetsDirectional.only(end: 18.0),
              child: GestureDetector(
                onTap: () {
                  // navigate to profile screen
                },
                child: Image.network(
                  controller.customerInfoModel?.data?.image ??
                      "https://www.google.com/url?sa=i&url=https%3A%2F%2Fwww.nicepng.com%2Fourpic%2Fu2y3a9e6t4o0a9w7_profile-picture-default-png%2F&psig=AOvVaw3n7PAtdUUIbZcbUyCOc0M2&ust=1722982347136000&source=images&cd=vfe&opi=89978449&ved=0CBEQjRxqFwoTCJi-i8jv3ocDFQAAAAAdAAAAABAR",
                  width: 32.0,
                  height: 32.0,
                ),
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
        builder: (controller) => screens[currentIndex],
      ),
      bottomNavigationBar: GetBuilder<HomeLayoutControllerImp>(
        builder: (controller) {
          return BottomNavigationBar(
            currentIndex: currentIndex,
            onTap: (index) {
              controller.changeBottomIndex(index);
            },
            items: [
              BottomNavigationBarItem(
                  icon: Icon(
                    Icons.home_outlined,
                    size: 27.0,
                    color: currentIndex == 0
                        ? AppColors.primaryColor
                        : AppColors.grey2.withOpacity(0.8),
                  ),
                  label: '23'.tr),
              BottomNavigationBarItem(
                  icon: Image.asset(
                    Assets.imagesAnnouncementIcon,
                    filterQuality: FilterQuality.high,
                    color: currentIndex == 1
                        ? AppColors.primaryColor
                        : AppColors.grey2,
                  ),
                  label: '24'.tr),
              BottomNavigationBarItem(
                  icon: Image.asset(
                    Assets.imagesOutageIcon,
                    color: currentIndex == 2
                        ? AppColors.primaryColor
                        : AppColors.grey2,
                  ),
                  label: '25'.tr),
              BottomNavigationBarItem(
                  icon: Image.asset(
                    Assets.imagesNotifyIcon,
                    color: currentIndex == 3
                        ? AppColors.primaryColor
                        : AppColors.grey2,
                  ),
                  label: '26'.tr),
              BottomNavigationBarItem(
                  icon: Icon(
                    Icons.menu,
                    color: currentIndex == 4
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
