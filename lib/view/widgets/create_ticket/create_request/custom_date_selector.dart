import 'package:csm_app/core/utils/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';

DateFormat dateFormat = DateFormat().add_yMd();

class CustomDatePicker extends StatelessWidget {
  CustomDatePicker({
    super.key,
    required this.controller,
    required this.enabled,
    this.height = 54.0,
    this.horizontalPadding = 18.0,
  });

  final TextEditingController controller;
  final bool? enabled;
  final double height;
  final double horizontalPadding;
  final now = DateTime.now();

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsetsDirectional.symmetric(horizontal: horizontalPadding),
      child: SizedBox(
        width: double.infinity,
        height: height,
        child: TextFormField(
          enabled: enabled,
          controller: controller,
          keyboardType: TextInputType.none,
          decoration: InputDecoration(
            hintText: '72'.tr,
            hintStyle: Theme.of(context)
                .textTheme
                .bodySmall!
                .copyWith(fontSize: 14.0, color: AppColors.grey2),
            border: const OutlineInputBorder(
              borderRadius: BorderRadius.all(Radius.circular(4.0)),
              borderSide: BorderSide(color: AppColors.grey),
            ),
            enabledBorder: const OutlineInputBorder(
              borderRadius: BorderRadius.all(Radius.circular(4.0)),
              borderSide: BorderSide(color: AppColors.grey),
            ),
            focusedBorder: const OutlineInputBorder(
              borderRadius: BorderRadius.all(Radius.circular(4.0)),
              borderSide: BorderSide(color: AppColors.grey),
            ),
            suffixIcon: const Icon(
              Icons.date_range_outlined,
            ),
          ),
          onTap: () {
            showDatePicker(
                    context: context,
                    initialDate: now,
                    firstDate: now,
                    lastDate: DateTime(now.year + 1, now.month, now.day))
                .then((value) {
              if (value != null) {
                controller.text = dateFormat.format(value);
              }
            });
          },
        ),
      ),
    );
  }
}
