import 'package:cached_network_image/cached_network_image.dart';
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
    HomeLayoutControllerImp hController = Get.find();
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
              Text(controller.customerInfoModel?.data?.firstName ??
                  "name loading.."),
            ],
          ),
        ),
        leading: Padding(
          padding: const EdgeInsetsDirectional.only(start: 18.0, top: 3.0),
          child: IconButton(
            iconSize: 29.0,
            onPressed: () {
              hController.goToChatPage();
            },
            icon: Image.asset(
              Assets.imagesChat,
              width: 21.0,
              height: 21.0,
              fit: BoxFit.cover,
            ),
          ),
        ),
        actions: [
          // -- User image --//
          GetBuilder<HomeLayoutControllerImp>(
            builder: (controller) {
              String? userImage;
              if (controller.customerInfoModel?.data?.image != null) {
                userImage = controller.customerInfoModel?.data?.image!;
              }
              return Padding(
                padding: const EdgeInsetsDirectional.only(end: 18.0, top: 4.0),
                //35 radius
                child: Container(
                  width: 32.0,
                  height: 32.0,
                  clipBehavior: Clip.antiAliasWithSaveLayer,
                  decoration: const BoxDecoration(
                    borderRadius: BorderRadius.all(Radius.circular(15.0)),
                  ),
                  child: (userImage != null && userImage.isNotEmpty)
                      ? CachedNetworkImage(
                          width: 32.0,
                          height: 32.0,
                          placeholder: (context, url) => Container(
                            height: 32.0,
                            width: 32.0,
                            color: AppColors.grey,
                          ),
                          imageUrl: userImage,
                          progressIndicatorBuilder:
                              (context, url, downloadProgress) =>
                                  CircularProgressIndicator(
                                      value: downloadProgress.progress),
                          errorWidget: (context, url, error) =>
                              const Icon(Icons.error),
                        )
                      : Image.asset(Assets.imagesProfileIcon),
                ),
              );
            },
          ),
        ],
        //-------- Search -------//
        bottom: PreferredSize(
          preferredSize: const Size(double.infinity, 60.0),
          child: Container(
            color: AppColors.primaryColor,
            alignment: Alignment.center,
            padding: const EdgeInsetsDirectional.symmetric(
                horizontal: 14.0, vertical: 14.0),
            child: GestureDetector(
              onTap: () {
                hController.goToSearchPage();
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
