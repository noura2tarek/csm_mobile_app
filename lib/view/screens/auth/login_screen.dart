import 'dart:developer';
import 'package:csm_app/core/utils/app_colors.dart';
import 'package:csm_app/core/utils/app_images.dart';
import 'package:flutter/material.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_navigation/get_navigation.dart';
import '../../../core/utils/app_routes.dart';
import '../../../core/utils/app_strings_en.dart';
import '../../widgets/auth/custom_form_field.dart';
import '../../widgets/custom_button.dart';

// tdo: make it with getx controller and complete logic
// methods: login, change password visibility
class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  bool check = true;
  final formKey = GlobalKey<FormState>();
  bool obsecurePassword = true;
  IconData icon = Icons.visibility_outlined;

  @override
  Widget build(BuildContext context) {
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
                  padding: const EdgeInsets.only(
                      left: 30.0, top: 30.0, bottom: 40.0),
                  child: Image.asset(
                    Assets.imagesAitbLogo,
                    height: 100.0,
                    width: 100.0,
                  ),
                ),
                /* ------------- Strings ------------- */
                const Padding(
                  padding: EdgeInsets.only(left: 30.0),
                  child: Text(
                    AppStringsEn.welcomeTo,
                    style: TextStyle(
                      color: AppColors.primaryColor,
                      fontSize: 24.0,
                      fontWeight: FontWeight.normal,
                    ),
                  ),
                ),
                const Padding(
                  padding: EdgeInsets.only(left: 30.0),
                  child: Text(
                    AppStringsEn.cssServicesPortal,
                    style: TextStyle(
                      color: AppColors.primaryColor,
                      fontSize: 24.0,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
                const SizedBox(
                  height: 10.0,
                ),
                const Padding(
                  padding: EdgeInsets.only(
                    left: 30.0,
                  ),
                  child: Text(
                    AppStringsEn.loginToRequest,
                    style: TextStyle(
                      color: AppColors.primaryColor,
                      fontSize: 15.0,
                      fontWeight: FontWeight.normal,
                    ),
                  ),
                ),
                const SizedBox(
                  height: 40.0,
                ),
                /* ------------ User Name Text Field ---------- */
                Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 30.0,
                  ),
                  child: CustomFormField(
                    hintText: AppStringsEn.userName,
                    keyboardType: TextInputType.text,
                    validatorMethod: (value) {
                      if (value!.isEmpty) {
                        return AppStringsEn.enterValidName;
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
                  padding: const EdgeInsets.symmetric(horizontal: 30.0),
                  child: CustomFormField(
                    hintText: AppStringsEn.password,
                    keyboardType: TextInputType.visiblePassword,
                    obsecure: obsecurePassword,
                    suffixIcon: IconButton(
                      icon: Icon(obsecurePassword
                          ? Icons.visibility_outlined
                          : Icons.visibility_off_outlined),
                      onPressed: () {
                        // change password visibility
                        setState(() {
                          obsecurePassword = !obsecurePassword;
                        });
                      },
                    ),
                    validatorMethod: (value) {
                      if (value!.isEmpty) {
                        return AppStringsEn.passwordCantBeEmpt;
                      } else {
                        return null;
                      }
                    },
                  ),
                ),
                /* ----------- Remember me Button ---------- */
                Padding(
                  padding: const EdgeInsets.symmetric(
                      vertical: 10.0, horizontal: 15.0),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.start,
                    children: [
                      Checkbox(
                        value: check,
                        onChanged: (value) {
                          setState(() {
                            if (value != null) check = value;
                          });
                        },
                      ),
                      const Text(
                        AppStringsEn.rememberMe,
                        style: TextStyle(
                          color: AppColors.black,
                          fontSize: 13.0,
                          fontWeight: FontWeight.normal,
                        ),
                      ),
                    ],
                  ),
                ),

                /* ----------- Login Button ---------- */
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 30.0),
                  child: CustomButton(
                    onPressed: () {
                      setState(() {
                        if (formKey.currentState!.validate()) {
                          log(AppStringsEn.validData);
                          // login function

                          // after login success , save key to shared pref

                          // nav to home
                          Get.offNamed(AppRoutes.homeLayoutRoute);
                        }
                      });
                    },
                    buttonText: AppStringsEn.login,
                  ),
                ),
                const SizedBox(
                  height: 2.0,
                ),
                /* ----------- Forgot password Button ---------- */
                Padding(
                  padding: const EdgeInsets.only(right: 18.0),
                  child: Align(
                    alignment: Alignment.bottomRight,
                    child: TextButton(
                      onPressed: () {
                        // forget password method call
                      },
                      child: Text(
                        AppStringsEn.forgotPassword,
                        style: TextStyle(
                          color: AppColors.black,
                          fontSize: 13.0,
                          fontWeight: FontWeight.w500, //medium
                        ),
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
