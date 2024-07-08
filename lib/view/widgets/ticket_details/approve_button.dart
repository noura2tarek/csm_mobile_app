import 'package:flutter/material.dart';
import '../../../core/utils/app_colors.dart';
import '../../../core/utils/app_styles.dart';

class ApproveButton extends StatelessWidget {
  const ApproveButton(
      {super.key,
      required this.buttonText,
      required this.bgColor,
      required this.onPressed});

  final String buttonText;
  final Color bgColor;
  final void Function()? onPressed;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: MediaQuery.of(context).size.width / 2.3,
      height: 41.0,
      decoration: BoxDecoration(
        color: bgColor,
        borderRadius: BorderRadius.circular(4.0),
      ),
      child: MaterialButton(
        shape: OutlineInputBorder(
          borderRadius: BorderRadius.circular(4.0),
          borderSide: BorderSide.none,
        ),
        height: 41.0,
        onPressed: onPressed,
        child: Text(
          buttonText,
          style: AppStyles.poppinsRegularStyle15(color: AppColors.white),
        ),
      ),
    );
  }
}
