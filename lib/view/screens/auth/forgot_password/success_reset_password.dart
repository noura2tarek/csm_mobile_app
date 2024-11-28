import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../../controllers/auth/success_reset_password_controller.dart';
import '../../../../core/utils/app_colors.dart';
import '../../../widgets/custom_appbar.dart';
import '../../../widgets/custom_button.dart';

class SuccessResetPasswordScreen extends StatelessWidget {
  const SuccessResetPasswordScreen({super.key});

  @override
  Widget build(BuildContext context) {
    SuccessResetPasswordControllerImp controller = Get.find<SuccessResetPasswordControllerImp>();
    return Scaffold(
      appBar: CustomAppBar(
        title: '135'.tr,
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 24.0, vertical: 33.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            const SizedBox(),
            const Icon(
              Icons.check_circle_outline,
              size: 170.0,
              color: AppColors.primaryColor,
            ),
            //-- Success text --//
            Text(
              '141'.tr,
              style: Theme.of(context)
                  .textTheme
                  .headlineMedium!
                  .copyWith(fontSize: 20.0),
              textAlign: TextAlign.center,
            ),
            //-- Back to login button -- //
            CustomButton(
              borderRadius: 29.0,
              height: 46.0,
              buttonText: '95'.tr,
              onPressed: () {
                controller.goToLogin();
              },
            ),
          ],
        ),
      ),
    );
  }
}
