import 'package:flutter/material.dart';
import '../../../core/utils/app_colors.dart';

class CustomDropDownButton extends StatelessWidget {
  const CustomDropDownButton({
    super.key,
    required this.value,
    required this.options,
    required this.onChanged,
    this.width = 158.0,
    this.horizontalPadding = 18.0,
  });

  final String value;
  final double width;
  final double horizontalPadding;
  final List<String> options;
  final void Function(String?)? onChanged;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: width,
      height: 59.0,
      child: DropdownButtonFormField<String>(
        borderRadius: BorderRadius.circular(4.0),
        iconEnabledColor: AppColors.grey2,
        padding: EdgeInsetsDirectional.symmetric(horizontal: horizontalPadding),
        decoration: const InputDecoration(
          border: OutlineInputBorder(
            borderRadius: BorderRadius.all(Radius.circular(4.0)),
            borderSide: BorderSide(color: AppColors.grey),
          ),
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.all(Radius.circular(4.0)),
            borderSide: BorderSide(color: AppColors.grey),
          ),
          focusedBorder: OutlineInputBorder(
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
                  style: Theme.of(context).textTheme.bodySmall!.copyWith(
                        fontSize: 14.0,
                        color: AppColors.black3,
                      ),
                ),
              ),
            )
            .toList(),
        onChanged: onChanged,
      ),
    );
  }
}
