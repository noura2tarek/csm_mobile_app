import 'dart:developer';
import 'package:csm_app/core/utils/app_colors.dart';
import 'package:csm_app/core/utils/app_images.dart';
import 'package:csm_app/core/utils/app_styles.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../controllers/auth/login_controller.dart';
import '../../../core/utils/app_strings_en.dart';
import '../../widgets/auth/custom_form_field.dart';
import '../../widgets/custom_button.dart';

class LoginScreen extends StatelessWidget {
  LoginScreen({super.key});

  final formKey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    LoginControllerImp controller = Get.put(LoginControllerImp(), permanent: true);
    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          child: Form(
            key: formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                /* ------------ logo photo ----------- */
                Padding(
                  padding: const EdgeInsetsDirectional.only(
                    start: 30.0,
                    top: 30.0,
                    bottom: 40.0,
                  ),
                  child: Image.asset(
                    Assets.imagesAitbLogo,
                    height: 100.0,
                    width: 100.0,
                  ),
                ),
                /* ------------- Strings ------------- */
                Padding(
                  padding: const EdgeInsetsDirectional.only(start: 30.0),
                  child: Text(
                    '1'.tr,
                    style: AppStyles.poppinsRegularStyle24(),
                  ),
                ),
                Padding(
                  padding: const EdgeInsetsDirectional.only(start: 30.0),
                  child: Text(
                    '2'.tr,
                    style: AppStyles.poppinsRegularStyle24(
                        fontWeight: FontWeight.bold),
                  ),
                ),
                const SizedBox(
                  height: 10.0,
                ),
                Padding(
                  padding: const EdgeInsetsDirectional.only(start: 30.0),
                  child: Text(
                    '3'.tr,
                    style: AppStyles.poppinsRegularStyle15(),
                  ),
                ),
                const SizedBox(
                  height: 40.0,
                ),
                /* ------------ Email Text Field ---------- */
                Padding(
                  padding: const EdgeInsetsDirectional.symmetric(
                    horizontal: 30.0,
                  ),
                  child: CustomFormField(
                    controller: controller.emailController,
                    hintText: 'Enter your email',
                    keyboardType: TextInputType.text,
                    validatorMethod: (value) {
                      if (value!.isEmpty) {
                        return '41'.tr;
                      } else {
                        return null;
                      }
                    },
                  ),
                ),
                const SizedBox(
                  height: 15.0,
                ),
                /* ------------  Password Text Field ---------- */
                Padding(
                  padding:
                      const EdgeInsetsDirectional.symmetric(horizontal: 30.0),
                  child: GetBuilder<LoginControllerImp>(
                    builder: (controller) => CustomFormField(
                      controller: controller.passwordController,
                      hintText: '5'.tr,
                      keyboardType: TextInputType.visiblePassword,
                      obsecure: controller.obsecure,
                      suffixIcon: controller.suffixIcon,
                      suffixPressed: () {
                        controller.changePassword1Visibility();
                      },
                      validatorMethod: (value) {
                        if (value!.isEmpty) {
                          return '42'.tr;
                        } else {
                          return null;
                        }
                      },
                    ),
                  ),
                ),
                /* ----------- Remember me Button ---------- */
                Padding(
                  padding: const EdgeInsetsDirectional.symmetric(
                      vertical: 10.0, horizontal: 15.0),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.start,
                    children: [
                      GetBuilder<LoginControllerImp>(
                        builder: (LoginControllerImp controller) => Checkbox(
                          value: controller.check,
                          onChanged: (value) =>
                              controller.rememberMeMethod(value),
                        ),
                      ),
                      Text(
                        '6'.tr,
                        style: AppStyles.poppinsRegularStyle13(
                            color: AppColors.black),
                      ),
                    ],
                  ),
                ),

                /* ----------- Login Button ---------- */
                Padding(
                  padding:
                      const EdgeInsetsDirectional.symmetric(horizontal: 30.0),
                  child: CustomButton(
                    onPressed: () {
                      if (formKey.currentState!.validate()) {
                        log(AppStringsEn.validData);
                        // login method /////////////
                        controller.login(
                          email: controller.emailController.text,
                          password: controller.passwordController.text,
                        );
                      }
                    },
                    buttonText: '7'.tr,
                  ),
                ),
                const SizedBox(
                  height: 2.0,
                ),
                /* ----------- Forgot password Button ---------- */
                Padding(
                  padding:
                      const EdgeInsetsDirectional.symmetric(horizontal: 18.0),
                  child: Align(
                    alignment: Alignment.bottomRight,
                    child: TextButton(
                      onPressed: () {
                        // nav to  forget password
                        controller.goToForgetPassword();
                      },
                      child: Text(
                        '8'.tr,
                        style: AppStyles.poppinsMediumStyle13(),
                      ),
                    ),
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
