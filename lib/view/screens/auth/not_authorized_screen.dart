import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../core/utils/app_colors.dart';
import '../../../core/utils/app_styles.dart';

// when agent / admin users tyy to login in to app, this page will appear
class NotAuthorizedScreen extends StatelessWidget {
  const NotAuthorizedScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Center(
          child: Padding(
            padding: const EdgeInsetsDirectional.all(20.0),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(
                  Icons.error_outline_outlined,
                  color: AppColors.redColor,
                  size: 60.0,
                ),
                const SizedBox(
                  height: 20.0,
                ),
                Padding(
                  padding:
                      const EdgeInsetsDirectional.symmetric(horizontal: 8.0),
                  child: Text(
                    '70'.tr,
                    textAlign: TextAlign.center,
                    style: AppStyles.poppinsSemiBoldStyle20(),
                  ),
                ),
                const SizedBox(
                  height: 10.0,
                ),
                Padding(
                  padding:
                      const EdgeInsetsDirectional.symmetric(horizontal: 8.0),
                  child: Text(
                    '71'.tr,
                    textAlign: TextAlign.center,
                    style:
                        AppStyles.poppinsMediumStyle18(color: AppColors.black),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
