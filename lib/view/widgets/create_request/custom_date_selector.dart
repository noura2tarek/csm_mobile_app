import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';
import '../../../core/utils/app_colors.dart';
import '../../../core/utils/app_styles.dart';

DateFormat dateFormat = DateFormat().add_yMd();

class CustomDatePicker extends StatefulWidget {
  const CustomDatePicker({
    super.key,
    required this.controller,
    required this.questionText,
  });

  final String questionText;
  final TextEditingController controller;

  @override
  State<CustomDatePicker> createState() => _CustomDatePickerState();
}

class _CustomDatePickerState extends State<CustomDatePicker> {
  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsetsDirectional.only(start: 18.0, top: 20.0),
          child: Text(
            widget.questionText,
            style: AppStyles.poppinsRegularStyle16(),
          ),
        ),
        const SizedBox(
          height: 10.0,
        ),
        Padding(
          padding: const EdgeInsetsDirectional.symmetric(horizontal: 18.0),
          child: SizedBox(
            width: 162.0,
            child: TextFormField(
              controller: widget.controller,
              keyboardType: TextInputType.none,
              decoration: InputDecoration(
                hintText: '72'.tr,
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
                        firstDate: DateTime.now(),
                        lastDate: DateTime(2026, 8, 30))
                    .then((value) {
                  if (value != null) {
                    widget.controller.text = dateFormat.format(value);
                  }
                });
              },
            ),
          ),
        ),
      ],
    );
  }
}
