import 'package:csm_app/view/widgets/auth/custom_text_auth.dart';
import 'package:csm_app/view/widgets/choose_ticket_type/continue_button.dart';
import 'package:flutter/material.dart';
import 'package:flutter_otp_text_field/flutter_otp_text_field.dart';
import 'package:get/get.dart';
import '../../../../controllers/auth/verify_code_controller.dart';
import '../../../../core/utils/app_colors.dart';
import '../../../widgets/custom_appbar.dart';

class VerifyCodeScreen extends StatelessWidget {
  const VerifyCodeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    VerifyCodeControllerImp controller = Get.find<VerifyCodeControllerImp>();
    return Scaffold(
      appBar: CustomAppBar(
        title: '131'.tr,
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsetsDirectional.symmetric(
            horizontal: 25.0,
            vertical: 33.0,
          ),
          child: Column(
            children: [
              //-- Verification text --//
              Text(
                '132'.tr,
                style: Theme.of(context).textTheme.headlineLarge!,
                textAlign: TextAlign.center,
              ),
              const SizedBox(
                height: 10.0,
              ),
              GetBuilder<VerifyCodeControllerImp>(
                builder: (controller) => CustomTextAuth(
                  text: "${"133".tr}${controller.userEmail}",
                ),
              ),

              //-- OTP field to receive code --//
              Container(
                margin: const EdgeInsets.symmetric(vertical: 70.0),
                child: OtpTextField(
                  numberOfFields: 4,
                  borderColor: AppColors.darkGrey,
                  enabledBorderColor: AppColors.darkGrey,
                  focusedBorderColor: AppColors.primaryColor,
                  cursorColor: AppColors.primaryColor,
                  textStyle: const TextStyle(color: AppColors.darkGrey),
                  fieldWidth: 50.0,
                  margin: const EdgeInsets.symmetric(horizontal: 5.0),
                  borderRadius: BorderRadius.circular(17.0),
                  //set to true to show as box or false to show as dash
                  showFieldAsBox: true,
                  //runs when a code is typed in
                  onCodeChanged: (String code) {
                    //handle validation or checks here
                  },
                  //runs when every text field is filled
                  onSubmit: (String verificationCode) {
                    controller.checkCode(code: verificationCode);
                  }, // end onSubmit
                ),
              ),
              ContinueButton(
                onPressed: () {
                  controller.continueM();
                },
              ),
              //-- Resend OTP code button --//
              TextButton(
                onPressed: () {
                  controller.resendCode();
                },
                child: Text('134'.tr),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
