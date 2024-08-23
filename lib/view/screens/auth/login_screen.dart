import 'dart:developer';
import 'package:csm_app/core/utils/app_images.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../controllers/auth/login_controller.dart';
import '../../../core/utils/app_colors.dart';
import '../../../core/utils/app_strings_en.dart';
import '../../widgets/auth/custom_form_field.dart';
import '../../widgets/custom_button.dart';

class LoginScreen extends StatelessWidget {
  LoginScreen({super.key});

  final formKey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    LoginControllerImp controller = Get.find();
    return Scaffold(
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            child: Form(
              key: formKey,
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  /* ------------ logo photo ----------- */
                  Padding(
                    padding: const EdgeInsetsDirectional.only(
                      start: 30.0,
                      top: 30.0,
                      bottom: 30.0,
                    ),
                    child: Image.asset(
                      Assets.imagesAitbLogo,
                      height: 100.0,
                      width: 100.0,
                    ),
                  ),
                  /* ------------- Strings ------------- */
                  Padding(
                    padding: const EdgeInsetsDirectional.only(
                        start: 30.0, bottom: 10.0),
                    child: Text(
                      '1'.tr,
                      style: Theme.of(context).textTheme.headlineMedium,
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsetsDirectional.only(start: 30.0),
                    child: Text(
                      '2'.tr,
                      style: Theme.of(context)
                          .textTheme
                          .headlineMedium!
                          .copyWith(fontWeight: FontWeight.bold),
                    ),
                  ),
                  const SizedBox(
                    height: 8.0,
                  ),
                  Padding(
                    padding: const EdgeInsetsDirectional.only(start: 30.0),
                    child: Text(
                      '3'.tr,
                      style: Theme.of(context).textTheme.bodyMedium,
                    ),
                  ),
                  const SizedBox(
                    height: 30.0,
                  ),
                  /* ------------ Email Text Field ---------- */
                  Padding(
                    padding: const EdgeInsetsDirectional.symmetric(
                      horizontal: 30.0,
                    ),
                    child: CustomFormField(
                      controller: controller.emailController,
                      hintText: '4'.tr,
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
                            activeColor: AppColors.orange,
                            onChanged: (value) =>
                                controller.rememberMeMethod(value),
                          ),
                        ),
                        Text(
                          '6'.tr,
                          style: Theme.of(context)
                              .textTheme
                              .bodySmall!
                              .copyWith(fontSize: 13.0),
                        ),
                      ],
                    ),
                  ),
                  /* ----------- Login Button ---------- */
                  Padding(
                    padding:
                        const EdgeInsetsDirectional.symmetric(horizontal: 30.0),
                    child: GetX<LoginControllerImp>(
                      builder: (controller) {
                        if (controller.isLoading.value) {
                          return Container(
                            width: double.infinity,
                            height: 50.0,
                            decoration: BoxDecoration(
                              color: AppColors.primaryColor.withOpacity(0.7),
                            ),
                            child: MaterialButton(
                              height: 50.0,
                              onPressed: () {},
                              child: const CircularProgressIndicator(
                                color: AppColors.white,
                              ),
                            ),
                          );
                        } else {
                          return CustomButton(
                            onPressed: () {
                              if (formKey.currentState!.validate()) {
                                log(AppStringsEn.validData);
                                ///// login method //////
                                controller.login(
                                  email: controller.emailController.text,
                                  password: controller.passwordController.text,
                                );
                              }
                            },
                            buttonText: '7'.tr,
                          );
                        }
                      },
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
                          style: Theme.of(context)
                              .textTheme
                              .bodySmall!
                              .copyWith(
                                  fontWeight: FontWeight.w500, fontSize: 13.0),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
