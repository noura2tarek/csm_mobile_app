import 'package:flutter/material.dart';
import '../../../core/utils/app_colors.dart';
import '../../../core/utils/app_styles.dart';

class CustomDropDownButton extends StatelessWidget {
  const CustomDropDownButton(
      {super.key, required this.value, required this.options, this.onChanged});
  final String value;
  final List<String> options;
  final void Function(String?)? onChanged;
  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 139.0,
      height: 59.0,
      child: DropdownButtonFormField<String>(
        borderRadius: BorderRadius.circular(4.0),
        iconEnabledColor: AppColors.grey2,
        padding: const EdgeInsetsDirectional.only(start: 18.0, end: 18.0),
        decoration: const InputDecoration(
          border: OutlineInputBorder(
            borderRadius: BorderRadius.all(Radius.circular(4.0)),
            borderSide: BorderSide(color: AppColors.grey),
          ),
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.all(Radius.circular(4.0)),
            borderSide: BorderSide(color: AppColors.grey),
          ),
          focusedBorder:  OutlineInputBorder(
            borderRadius: BorderRadius.all(Radius.circular(4.0)),
            borderSide: BorderSide(color: AppColors.grey),
          ),
        ),
        value: value,
        isExpanded: true,
        items: options
            .map(
              (item) => DropdownMenuItem<String>(
                value: item,
                child: Text(
                  item,
                  style:
                      AppStyles.poppinsRegularStyle14(color: AppColors.black3),
                ),
              ),
            )
            .toList(),
        onChanged: onChanged,
      ),
    );
  }
}
