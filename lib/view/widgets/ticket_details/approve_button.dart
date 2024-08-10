import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../core/utils/app_colors.dart';

class ApproveButton extends StatelessWidget {
  const ApproveButton({super.key, required this.onPressed});

  final void Function()? onPressed;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: MediaQuery.of(context).size.width / 2.3,
      height: 41.0,
      decoration: BoxDecoration(
        color: AppColors.approveColor,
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
          '61'.tr,
          style: Theme.of(context)
              .textTheme
              .bodyMedium!
              .copyWith(color: AppColors.white),
        ),
      ),
    );
  }
}
