import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../core/utils/app_colors.dart';
import 'custom_button.dart';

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
  void Function()? onPressed,
}) {
  return Get.defaultDialog(
    backgroundColor: AppColors.white,
    radius: BorderSide.strokeAlignOutside,
    title: '',
    titlePadding: EdgeInsets.zero,
    content: SizedBox(
      width: Get.width,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            (ticketType == 'incident') ? titleForIncident : titleForRequest,
            style: Theme.of(context)
                .textTheme
                .bodyLarge
                ?.copyWith(fontWeight: FontWeight.w600),
          ),
          const SizedBox(
            height: 35.0,
          ),
          Text(
            bodyText,
            style: Theme.of(context)
                .textTheme
                .bodyMedium!
                .copyWith(color: AppColors.black),
          ),
          const SizedBox(height: 10.0),
          Text(
            (ticketType == 'incident') ? sureForIncident : sureForRequest,
            style: Theme.of(context)
                .textTheme
                .bodyMedium!
                .copyWith(color: AppColors.black),
          ),
        ],
      ),
    ),
    contentPadding: const EdgeInsetsDirectional.all(16.0),
    actions: [
      Row(
        mainAxisAlignment: MainAxisAlignment.end,
        children: [
          CustomButton(
            width: 90.0,
            height: 40.0,
            textColor: AppColors.black,
            bgColor: AppColors.grey300!.withOpacity(0.6),
            buttonText: '43'.tr,
            onPressed: () => Get.back(),
          ),
          const SizedBox(width: 15.0),
          MaterialButton(
            onPressed: onPressed,
            height: 40.0,
            color: buttonColor,
            child: Text(
              buttonText,
              style: Theme.of(context)
                  .textTheme
                  .bodyMedium!
                  .copyWith(color: AppColors.white),
            ),
          ),
        ],
      ),
    ],
  );
}
