import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../../controllers/auth/success_reset_password_controller.dart';
import '../../../../core/utils/app_colors.dart';
import '../../../widgets/custom_appBar.dart';
import '../../../widgets/custom_button.dart';

class SuccessResetPasswordScreen extends StatelessWidget {
  const SuccessResetPasswordScreen({super.key});

  @override
  Widget build(BuildContext context) {
    SuccessResetPasswordControllerImp controller = Get.find();
    return Scaffold(
      appBar: const CustomAppBar(
        title: 'Reset password',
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
            // AspectRatio(
            //   aspectRatio: 4/3.5,
            //   child: Image.asset(
            //     Assets.imagesCheckSuccess,
            //     height: 250.0,
            //     filterQuality: FilterQuality.high,
            //     fit: BoxFit.fill,
            //   ),
            // ),
            //title text
            Text(
              'Your Password has been reset \n Successfully!',
              style: Theme.of(context)
                  .textTheme
                  .headlineMedium!
                  .copyWith(fontSize: 20.0),
              textAlign: TextAlign.center,
            ),
            // login button
            CustomButton(
              borderRadius: 29.0,
              height: 46.0,
              buttonText: "Back to login",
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
