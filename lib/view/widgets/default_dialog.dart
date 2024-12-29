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
  void Function()? confirmPressed,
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
          // title
          Text(
            (ticketType == 'incident') ? titleForIncident : titleForRequest,
            style: Theme.of(context)
                .textTheme
                .bodyLarge
                ?.copyWith(fontWeight: FontWeight.w600),
          ),
          const SizedBox(
            height: 20.0,
          ),
          // body text 1
          Text(
            bodyText,
            style: Theme.of(context)
                .textTheme
                .bodyMedium!
                .copyWith(color: AppColors.black),
          ),
          const SizedBox(height: 10.0),
          //second text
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
    cancel: CustomButton(
      width: null,
      height: 40.0,
      textColor: AppColors.black,
      bgColor: AppColors.grey300!.withValues(alpha: 0.6),
      buttonText: '43'.tr,
      onPressed: () => Get.back(),
    ),
    confirm: CustomButton(
      width: null,
      height: 40.0,
      buttonText: buttonText,
      onPressed: confirmPressed,
      bgColor: buttonColor,
    ),
    // actions: [
    //   Row(
    //     children: [
    //       Expanded(
    //         child: CustomButton(
    //           height: 40.0,
    //           textColor: AppColors.black,
    //           bgColor: AppColors.grey300!.withOpacity(0.6),
    //           buttonText: '43'.tr,
    //           onPressed: () => Get.back(),
    //         ),
    //       ),
    //       const SizedBox(width: 15.0),
    //       Expanded(
    //         child: MaterialButton(
    //           padding: const EdgeInsetsDirectional.all(8.0),
    //           onPressed: onPressed,
    //           height: 40.0,
    //           color: buttonColor,
    //           child: Text(
    //             buttonText,
    //             style: Theme.of(context)
    //                 .textTheme
    //                 .bodyMedium!
    //                 .copyWith(color: AppColors.white),
    //           ),
    //         ),
    //       ),
    //     ],
    //   ),
    // ],
  );
}
