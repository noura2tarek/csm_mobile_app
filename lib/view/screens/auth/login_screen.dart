import 'dart:developer';
import 'package:csm_app/core/utils/app_colors.dart';
import 'package:csm_app/core/utils/app_images.dart';
import 'package:csm_app/core/utils/app_styles.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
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
                  padding: const EdgeInsetsDirectional.only(
                      start: 30.0, top: 30.0, bottom: 40.0, ),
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
                  padding: const  EdgeInsetsDirectional.only(start: 30.0),
                  child: Text(
                    '2'.tr,
                    style: AppStyles.poppinsRegularStyle24(fontWeight: FontWeight.bold),
                  ),
                ),
                const SizedBox(
                  height: 10.0,
                ),
                 Padding(
                  padding: const  EdgeInsetsDirectional.only(start: 30.0),
                  child: Text(
                    '3'.tr,
                    style:AppStyles.poppinsRegularStyle15(),
                  ),
                ),
                const SizedBox(
                  height: 40.0,
                ),
                /* ------------ User Name Text Field ---------- */
                Padding(
                  padding: const EdgeInsetsDirectional.symmetric(
                    horizontal: 30.0,
                  ),
                  child: CustomFormField(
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
                  padding: const EdgeInsetsDirectional.symmetric(horizontal: 30.0),
                  child: CustomFormField(
                    hintText: '5'.tr,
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
                        return '42'.tr;
                      } else {
                        return null;
                      }
                    },
                  ),
                ),
                /* ----------- Remember me Button ---------- */
                Padding(
                  padding: const  EdgeInsetsDirectional.symmetric(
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
                       Text(
                         '6'.tr,
                        style: AppStyles.poppinsRegularStyle13(color: AppColors.black),
                      ),
                    ],
                  ),
                ),

                /* ----------- Login Button ---------- */
                Padding(
                  padding: const EdgeInsetsDirectional.symmetric(horizontal: 30.0),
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
                    buttonText: '7'.tr,
                  ),
                ),
                const SizedBox(
                  height: 2.0,
                ),
                /* ----------- Forgot password Button ---------- */
                Padding(
                  padding: const EdgeInsetsDirectional.only(start: 18.0),
                  child: Align(
                    alignment: Alignment.bottomRight,
                    child: TextButton(
                      onPressed: () {
                        // forget password method call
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
