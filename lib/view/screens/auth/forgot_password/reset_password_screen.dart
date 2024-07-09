import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../../controllers/auth/reset_password_controller.dart';
import '../../../widgets/auth/custom_form_field.dart';
import '../../../widgets/custom_appBar.dart';
import '../../../widgets/custom_button.dart';

class ResetPasswordScreen extends StatelessWidget {
  const ResetPasswordScreen({super.key});

  @override
  Widget build(BuildContext context) {
    ResetPasswordControllerImp controller =
        Get.put(ResetPasswordControllerImp());
    return Scaffold(
      appBar: const CustomAppBar(
        title: 'Reset password',
      ),
      body: ListView(
        padding: const EdgeInsetsDirectional.symmetric(
          horizontal: 25.0,
          vertical: 33.0,
        ),
        children: [
          //title text
          Text(
            'New Password',
            style: Theme.of(context).textTheme.headlineLarge,
            textAlign: TextAlign.center,
          ),
          const SizedBox(
            height: 3.0,
          ),
          const Text("Please enter your new password"),

          GetBuilder<ResetPasswordControllerImp>(
            builder: (controller) => Container(
              margin: const EdgeInsets.only(top: 70.0, bottom: 9.0),
              child: CustomFormField(
                controller: controller.passwordController,
                labelText: "New Password",
                hintText: "Enter your password",
                suffixIcon: controller.suffixIcon1,
                suffixPressed: () {
                  controller.changePassword1Visibility();
                },
                keyboardType: TextInputType.visiblePassword,
                obsecure: controller.obsecure1,
                validatorMethod: (String? v) {
                  return 'password cannot be empty';
                },
              ),
            ),
          ),
          GetBuilder<ResetPasswordControllerImp>(
            builder: (controller) => CustomFormField(
              controller: controller.confirmPasswordController,
              labelText: "Confirm Password",
              hintText: "Renter your password",
              suffixIcon: controller.suffixIcon2,
              suffixPressed: () {
                controller.changePassword2Visibility();
              },
              keyboardType: TextInputType.visiblePassword,
              obsecure: controller.obsecure2,
              validatorMethod: (String? v) {
                return 'passwords don\'t match';
              },
            ),
          ),
          Container(
            margin: const EdgeInsets.only(top: 69.0),
            child: CustomButton(
              buttonText: "Continue", //save
              onPressed: () {
                controller.goToSuccessReset();
              },
            ),
          ),
        ],
      ),
    );
  }
}
