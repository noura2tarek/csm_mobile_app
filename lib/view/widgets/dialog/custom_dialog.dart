import 'package:csm_app/core/utils/app_strings_en.dart';
import 'package:csm_app/view/widgets/dialog/custom_dialog_body.dart';
import 'package:csm_app/view/widgets/dialog/custom_dialog_icon.dart';
import 'package:csm_app/view/widgets/dialog/ok_button.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../core/utils/app_colors.dart';

// Dialog with type success
// after creating request or incident or quick ticket
Future<dynamic> buildCustomDialog({
  required BuildContext context,
  required String ticketNumber,
  int? expectedTime,
  required String ticketType,
}) {
  return showDialog(
    context: context,
    barrierDismissible: false,
    builder: (BuildContext context) {
      return AlertDialog.adaptive(
        backgroundColor: AppColors.white,
        shape: RoundedRectangleBorder(
          side: BorderSide.none,
          borderRadius: BorderRadius.circular(10.0),
        ),
        icon: CustomDialogIcon(type: DialogType.SUCCESS),
        iconPadding: const EdgeInsetsDirectional.symmetric(vertical: 10.0),
        // title text
        title: RichText(
          text: TextSpan(
            children: [
              TextSpan(
                text: '181'.tr,
                style: Theme.of(context).textTheme.bodyLarge!.copyWith(
                      fontSize: 16.0,
                      fontWeight: FontWeight.w500,
                      color: AppColors.primaryColor.withValues(alpha: 0.8),
                    ),
              ),
              TextSpan(
                text: ticketType == AppStringsEn.request ? '182'.tr : '188'.tr,
                style: Theme.of(context).textTheme.bodyLarge!.copyWith(
                      fontSize: 16.0,
                      fontWeight: FontWeight.w500,
                      color: AppColors.black,
                    ),
              ),
            ],
          ),
        ),
        titlePadding: const EdgeInsetsDirectional.symmetric(horizontal: 17.0),
        contentPadding: const EdgeInsetsDirectional.symmetric(
          horizontal: 17.0,
          vertical: 10.0,
        ),
        //-- content widget
        content: Container(
          padding: const EdgeInsetsDirectional.symmetric(
            vertical: 12.0,
            horizontal: 6.0,
          ),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(5.0),
            color: AppColors.lightWhite,
            border: Border.all(color: AppColors.lightGrey2),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              // body text 1 -- request number or incident number
              CustomDialogBody(
                bodyText: ticketType == AppStringsEn.request
                    ? '${'183'.tr}$ticketNumber'
                    : '${'189'.tr}$ticketNumber',
              ),
              Visibility(
                visible: expectedTime != null,
                child: const SizedBox(height: 9.0),
              ),
              // Second text -- estimated delivery in minutes
              Visibility(
                visible: expectedTime != null,
                child: CustomDialogBody(
                  bodyText:
                      '${'184'.tr}${getEstimatedTime(expectedTime ?? 0)} ${hoursText(expectedTime ?? 0)}',
                ),
              ),
            ],
          ),
        ),
        actionsPadding: const EdgeInsetsDirectional.only(
          start: 17.0,
          end: 17.0,
          bottom: 10.0,
        ),
        actions: [
          // OK Button
          OkButton(),
        ],
      );
    },
  );
}



///////////////////////////////////////////////
/*------- Convert estimated time from minutes to hours --------*/
String getEstimatedTime(int expectedTime) {
  if (expectedTime == 0) return '0';
  double hours = (expectedTime / 60);
  int n = hours.round();
  return n.toString();
}

String hoursText(int expectedTime) {
  String hoursV = getEstimatedTime(expectedTime);
  int hours = int.parse(hoursV);
  // hour text
  if (hours == 1) return '186'.tr;
  // hours text
  return '187'.tr;
}
