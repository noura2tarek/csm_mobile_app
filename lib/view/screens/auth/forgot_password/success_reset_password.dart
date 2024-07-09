import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../../controllers/auth/success_reset_password_controller.dart';
import '../../../widgets/custom_appBar.dart';
import '../../../widgets/custom_button.dart';


class SuccessResetPasswordScreen extends StatelessWidget {
  const SuccessResetPasswordScreen({super.key});

  @override
  Widget build(BuildContext context) {
    SuccessResetPasswordControllerImp controller =
        Get.put(SuccessResetPasswordControllerImp());
    return Scaffold(
      appBar: const CustomAppBar(
        title: 'Reset password',
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 25.0, vertical: 33.0),
        child: Column(
          children: [
            // Image.asset(
            //   ImageAssets.checkImage,
            //   height: 250.0,
            //   filterQuality: FilterQuality.high,
            //   fit: BoxFit.fill,
            // ),

            //title text
            Container(
              margin: const EdgeInsets.symmetric(vertical: 40.0),
              child: Text(
                'Password changed Successfully!',
                style: Theme.of(context)
                    .textTheme
                    .headlineMedium!
                    .copyWith(fontSize: 22.0),
                textAlign: TextAlign.center,
              ),
            ),
            const Spacer(),
            // login button
            Container(
              margin: const EdgeInsets.only(bottom: 55.0),
              child: CustomButton(
                buttonText: "Back to login",
                onPressed: () {
                  controller.goToLogin();
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
