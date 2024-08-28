import 'package:csm_app/view/widgets/choose_ticket_type/continue_button.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../../controllers/auth/reset_password_controller.dart';
import '../../../widgets/auth/custom_form_field.dart';
import '../../../widgets/custom_appBar.dart';

class ResetPasswordScreen extends StatelessWidget {
  ResetPasswordScreen({super.key});

  final formKey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    ResetPasswordControllerImp controller = Get.find();
    return Scaffold(
      appBar: CustomAppBar(
        title: '135'.tr,
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsetsDirectional.symmetric(
            horizontal: 25.0,
            vertical: 33.0,
          ),
          child: Form(
            key: formKey,
            child: Column(
              children: [
                //-- New password text --//
                Text(
                  '136'.tr,
                  style: Theme.of(context).textTheme.headlineLarge,
                  textAlign: TextAlign.center,
                ),
                const SizedBox(
                  height: 3.0,
                ),
                // Please enter password text //
                Text('140'.tr),
                //----- New password text field -----//
                GetBuilder<ResetPasswordControllerImp>(
                  builder: (controller) => Container(
                    margin: const EdgeInsets.only(top: 70.0, bottom: 9.0),
                    child: CustomFormField(
                      controller: controller.passwordController,
                      labelText: '136'.tr,
                      hintText: '5'.tr,
                      suffixIcon: controller.suffixIcon1,
                      suffixPressed: () {
                        controller.changePassword1Visibility();
                      },
                      keyboardType: TextInputType.visiblePassword,
                      obsecure: controller.obsecure1,
                      validatorMethod: (String? v) {
                        if (v!.isEmpty) {
                          return '42'.tr;
                        } else {
                          return null;
                        }
                      },
                    ),
                  ),
                ),
                //----- Confirm password text field -----//
                GetBuilder<ResetPasswordControllerImp>(
                  builder: (controller) => CustomFormField(
                    controller: controller.confirmPasswordController,
                    labelText: '137'.tr,
                    hintText: '138'.tr,
                    suffixIcon: controller.suffixIcon2,
                    suffixPressed: () {
                      controller.changePassword2Visibility();
                    },
                    keyboardType: TextInputType.visiblePassword,
                    obsecure: controller.obsecure2,
                    onChanged: (v) {
                      if (!(v.compareTo(controller.passwordController.text) ==
                          0)) {
                        print('passwords don\'t match');
                      } else if ((v
                              .compareTo(controller.passwordController.text) ==
                          0)) {
                        print('passwords  match');
                      }
                    },
                    validatorMethod: (String? v) {
                      if (!(v?.compareTo(controller.passwordController.text) ==
                          0)) {
                        return '139'.tr;
                      } else {
                        return null;
                      }
                    },
                  ),
                ),
                /* ---------- Continue (Reset password button)--------*/
                Container(
                  margin: const EdgeInsets.only(top: 69.0),
                  child: ContinueButton(
                    onPressed: () {
                      if (formKey.currentState!.validate()) {
                        controller.resetPassword(
                          password: controller.passwordController.text,
                          confirmPassword:
                              controller.confirmPasswordController.text,
                        );
                      }
                    },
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
