import 'package:csm_app/core/utils/app_strings_en.dart';
import 'package:csm_app/view/widgets/dialog/custom_dialog_body.dart';
import 'package:csm_app/view/widgets/dialog/custom_dialog_icon.dart';
import 'package:csm_app/view/widgets/dialog/custom_dialog_title.dart';
import 'package:csm_app/view/widgets/dialog/ok_button.dart';
import 'package:flutter/material.dart';
import '../../../core/utils/app_colors.dart';

// Dialog with type warning in file picker process
// While adding attachments in add note or quick ticket or create incident

Future<dynamic> buildWarningDialog({
  required BuildContext context,
  required String contentText,
}) {
  return showDialog(
    context: context,
    barrierDismissible: true,
    builder: (BuildContext context) {
      return AlertDialog.adaptive(
        backgroundColor: AppColors.white,
        insetAnimationDuration: Duration(seconds: 1),
        insetAnimationCurve: Curves.bounceIn,
        shape: RoundedRectangleBorder(
          side: BorderSide.none,
          borderRadius: BorderRadius.circular(10.0),
        ),
        icon: CustomDialogIcon(type: DialogType.WARNING),
        iconPadding: const EdgeInsetsDirectional.symmetric(vertical: 10.0),
        // title text
        title: CustomDialogTitle(
          title: AppStringsEn.warning,
          fontSize: 19,
        ),
        titlePadding: const EdgeInsetsDirectional.symmetric(horizontal: 17.0),
        //-- content widget
        content: CustomDialogBody(
          bodyText: contentText,
          textAlign: TextAlign.center,
        ),
        actionsPadding: const EdgeInsetsDirectional.only(
          start: 17.0,
          end: 17.0,
          bottom: 18.0,
        ),
        actions: [
          // OK Button
          OkButton(),
        ],
      );
    },
  );
}
