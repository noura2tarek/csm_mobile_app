import 'package:flutter/material.dart';
import '../../../core/utils/app_colors.dart';
import '../../../core/utils/app_styles.dart';

class CustomDropDownButton extends StatelessWidget {
  const CustomDropDownButton({super.key, required this.value, required this.options, this.onChanged});
  final String value;
  final List<String> options ;
  final void Function(String?)? onChanged;
  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 139.0,
      height: 59.0,
      child: DropdownButtonFormField<String>(
        decoration: const InputDecoration(
          border: InputBorder.none,
        ),
        value: value,
        items: options
            .map(
              (item) => DropdownMenuItem<String>(
            value: item,
            child: Text(
              item,
              style: AppStyles.poppinsRegularStyle14(color: AppColors.black3),
            ),
          ),
        )
            .toList(),
        onChanged: onChanged,
      ),
    );
  }
}
