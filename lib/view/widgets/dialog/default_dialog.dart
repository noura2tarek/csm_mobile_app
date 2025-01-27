import 'package:csm_app/view/widgets/dialog/custom_dialog_body.dart';
import 'package:csm_app/view/widgets/dialog/custom_dialog_title.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../core/utils/app_colors.dart';
import '../custom_button.dart';

Future<dynamic> buildDefaultDialog({
  required String ticketType,
  required BuildContext context,
  required String titleForIncident,
  required String titleForRequest,
  required String bodyText,
  required String sureForIncident,
  required String sureForRequest,
  required String buttonText,
  required Color buttonColor,
  void Function()? confirmPressed,
}) {
  return showDialog(
    context: context,
    builder: (BuildContext context) {
      return AlertDialog.adaptive(
        backgroundColor: AppColors.white,
        shape: RoundedRectangleBorder(
          side: BorderSide.none,
          borderRadius: BorderRadius.circular(5.0),
        ),
        // title text
        title: CustomDialogTitle(
          title:
              (ticketType == 'incident') ? titleForIncident : titleForRequest,
        ),
        titlePadding: const EdgeInsetsDirectional.only(top: 16.0, start: 18.0),
        contentPadding: const EdgeInsetsDirectional.symmetric(
          vertical: 16.0,
          horizontal: 18.0,
        ),
        // -- content widget
        content: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisSize: MainAxisSize.min,
          children: [
            const SizedBox(
              height: 18.0,
            ),
            // body text 1
            CustomDialogBody(bodyText: bodyText),
            const SizedBox(height: 10.0),
            // Second text
            CustomDialogBody(
              bodyText:
                  (ticketType == 'incident') ? sureForIncident : sureForRequest,
            ),
          ],
        ),
        actionsAlignment: MainAxisAlignment.end,
        actions: [
          // Cancel button -- close the dialog
          CustomButton(
            width: null,
            height: 40.0,
            textColor: AppColors.black,
            bgColor: AppColors.grey300!.withValues(alpha: 0.6),
            buttonText: '43'.tr,
            onPressed: () => Get.back(),
          ),
          // Yes action Button
          CustomButton(
            width: null,
            height: 40.0,
            buttonText: buttonText,
            onPressed: confirmPressed,
            bgColor: buttonColor,
          ),
        ],
      );
    },
    // GET.default dialog
    // contentPadding: const EdgeInsetsDirectional.all(16.0),
    //content: Column(

    //)
    // cancel: CustomButton(
    //   width: null,
    //   height: 40.0,
    //   textColor: AppColors.black,
    //   bgColor: AppColors.grey300!.withValues(alpha: 0.6),
    //   buttonText: '43'.tr,
    //   onPressed: () => Get.back(),
    // ),
    // confirm: CustomButton(
    //   width: null,
    //   height: 40.0,
    //   buttonText: buttonText,
    //   onPressed: confirmPressed,
    //   bgColor: buttonColor,
    // ),
  );
}

