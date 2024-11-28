import 'package:csm_app/view/widgets/custom_appbar.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../../controllers/auth/forgot_password_controller.dart';
import '../../../widgets/auth/custom_form_field.dart';
import '../../../widgets/auth/custom_text_auth.dart';
import '../../../widgets/choose_ticket_type/continue_button.dart';

class ForgetPasswordScreen extends StatelessWidget {
  ForgetPasswordScreen({super.key});

  final formKey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    ForgotPasswordControllerImp controller = Get.find<ForgotPasswordControllerImp>();
    return Scaffold(
      appBar: CustomAppBar(
        title: '129'.tr,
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
                //-- Forgot password text --//
                Text(
                  '129'.tr,
                  style: Theme.of(context).textTheme.headlineLarge,
                  textAlign: TextAlign.center,
                ),
                const SizedBox(
                  height: 10.0,
                ),
                //-- please enter email text --//
                CustomTextAuth(
                  text: '130'.tr,
                ),
                Container(
                  margin: const EdgeInsets.symmetric(vertical: 70.0),
                  child: CustomFormField(
                    controller: controller.emailController,
                    labelText: '128'.tr,
                    hintText: '4'.tr,
                    suffixIcon: Icons.email_outlined,
                    keyboardType: TextInputType.emailAddress,
                    validatorMethod: (String? v) {
                      if (v!.isEmpty) {
                        return '41'.tr;
                      } else {
                        return null;
                      }
                    },
                  ),
                ),
                ContinueButton(
                  onPressed: () {
                    if (formKey.currentState!.validate()) {
                      controller.checkMail(
                          email: controller.emailController.text);
                    }
                  },
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
