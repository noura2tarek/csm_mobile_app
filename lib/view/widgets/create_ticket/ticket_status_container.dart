import 'package:flutter/material.dart';
import '../../../core/functions/functions.dart';
import '../../../core/utils/app_colors.dart';

class TicketStatusContainer extends StatelessWidget {
  const TicketStatusContainer({super.key, required this.status});

  final String? status;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 24.0,
      alignment: Alignment.center,
      padding:
          const EdgeInsetsDirectional.symmetric(vertical: 4.0, horizontal: 8.0),
      decoration: BoxDecoration(
        color: AppColors.orange.withValues(alpha: 0.22),
        borderRadius: const BorderRadius.all(Radius.circular(2.0)),
      ),
      child: Text(
        status != null ? capitalize(status!) : "NA",
        style: Theme.of(context)
            .textTheme
            .bodySmall!
            .copyWith(color: AppColors.redColor, fontSize: 11.0),
      ),
    );
  }
}
