import 'package:csm_app/view/widgets/custom_appBar.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../../controllers/auth/forgot_password_controller.dart';
import '../../../widgets/auth/custom_form_field.dart';
import '../../../widgets/auth/custom_text_auth.dart';
import '../../../widgets/custom_button.dart';

class ForgetPasswordScreen extends StatelessWidget {
  const ForgetPasswordScreen({super.key});

  @override
  Widget build(BuildContext context) {
    ForgotPasswordControllerImp controller =
        Get.put(ForgotPasswordControllerImp());
    return Scaffold(
      appBar: const CustomAppBar(
        title: 'Forgot Password',
      ),
      body: ListView(
        padding: const EdgeInsetsDirectional.symmetric(
          horizontal: 25.0,
          vertical: 33.0,
        ),
        children: [
          //title text
          Text(
            'Forgot Password',
            style: Theme.of(context).textTheme.headlineLarge,
            textAlign: TextAlign.center,
          ),
          const SizedBox(
            height: 10.0,
          ),
          const CustomTextAuth(text: 'Please enter your email address to receive a verification code',),

          Container(
            margin: const EdgeInsets.symmetric(vertical: 70.0),
            child: CustomFormField(
              controller: controller.emailController,
              labelText: 'Email',
              hintText: 'Enter your email',
              suffixIcon: Icons.email_outlined,
              keyboardType: TextInputType.emailAddress,
              validatorMethod: (String? v) {
                return "email cannot be empty";
              },
            ),
          ),
          CustomButton(
            buttonText: 'Continue',
            onPressed: () {
              //put this method controller
              controller.goToVerifyCode();
            },
          ),
        ],
      ),
    );
  }
}


