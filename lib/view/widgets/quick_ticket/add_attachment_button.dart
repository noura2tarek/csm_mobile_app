import 'package:conditional_builder_null_safety/conditional_builder_null_safety.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../core/utils/app_colors.dart';
import '../../../core/utils/app_images.dart';

class AddAttachmentButton extends StatelessWidget {
  const AddAttachmentButton(
      {super.key, required this.onTab, this.attachEnabled = true});

  final void Function()? onTab;
  final bool attachEnabled;

  @override
  Widget build(BuildContext context) {
    return ConditionalBuilder(
      condition: attachEnabled,
      builder: (context) =>
          InkWell(
            splashColor: AppColors.grey.withValues(alpha: 0.2),
            onTap: onTab,
            child: SizedBox(
              height: 40.0,
              child: Padding(
                padding: const EdgeInsetsDirectional.symmetric(
                    horizontal: 8.0, vertical: 8.0),
                child: Row(
                  children: [
                    Image.asset(Assets.imagesAttachment),
                    const SizedBox(
                      width: 25.0,
                    ),
                    Text(
                      '39'.tr, // add attachment
                      style: Theme
                          .of(context)
                          .textTheme
                          .bodyMedium!
                          .copyWith(fontSize: 16.0, color: AppColors.grey3),
                    ),
                  ],
                ),
              ),
            ),
          ),
      fallback: (context) =>
          Container(
            height: 40.0,
            color: Colors.white24,
            padding: const EdgeInsetsDirectional.symmetric(
                horizontal: 8.0, vertical: 8.0),
            child: Row(
              children: [
                const Icon(Icons.not_interested_outlined, color: AppColors.primaryColor,),
                const SizedBox(
                  width: 25.0,
                ),
                Text(
                  '39'.tr, // add attachment
                  style: Theme
                      .of(context)
                      .textTheme
                      .bodyMedium!
                      .copyWith(fontSize: 16.0, color: AppColors.grey3),
                ),
              ],
            ),
          ),
    );
  }
}
