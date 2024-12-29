import 'package:csm_app/core/functions/functions.dart';
import 'package:csm_app/view/widgets/custom_appbar.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../../controllers/auth/forgot_password_controller.dart';
import '../../../widgets/auth/custom_form_field.dart';
import '../../../widgets/auth/custom_text_auth.dart';
import '../../../widgets/choose_ticket_type/continue_button.dart';

class ForgetPasswordScreen extends StatelessWidget {
  ForgetPasswordScreen({super.key});

  final _formKey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    ForgotPasswordControllerImp controller =
        Get.find<ForgotPasswordControllerImp>();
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
            key: _formKey,
            child: Column(
              children: [
                //-- Forgot password text --//
                Padding(
                  padding: const EdgeInsetsDirectional.only(bottom: 10.0),
                  child: Text(
                    '129'.tr,
                    style: Theme.of(context).textTheme.headlineLarge,
                    textAlign: TextAlign.center,
                  ),
                ),
                //-- please enter email text --//
                CustomTextAuth(
                  text: '130'.tr,
                ),
                /*---------- Email Text Field -----------*/
                Container(
                  margin: const EdgeInsets.symmetric(vertical: 70.0),
                  child: CustomFormField(
                    controller: controller.emailController,
                    labelText: '128'.tr,
                    hintText: '4'.tr,
                    suffixIcon: Icons.email_outlined,
                    keyboardType: TextInputType.emailAddress,
                    validatorMethod: (String? value) {
                      if (value!.isEmpty) {
                        return '41'.tr;
                      } else if (!value.isValidEmail) {
                        return '41'.tr;
                      } else {
                        return null;
                      }
                    },
                  ),
                ),
                /*---------- Continue Button -----------*/
                ContinueButton(
                  onPressed: () {
                    if (_formKey.currentState!.validate()) {
                      controller.checkMail(
                        email: controller.emailController.text,
                      );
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
