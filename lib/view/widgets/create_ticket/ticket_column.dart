import 'package:flutter/material.dart';
import '../../../core/utils/app_colors.dart';
import '../../../core/utils/app_styles.dart';

class TicketColumn extends StatelessWidget {
  const TicketColumn(
      {super.key,
      required this.ticketId,
      required this.ticketStatus,
      required this.title,
      required this.beforeDate,
      required this.date,
      required this.widthStatusContainer});

  final String ticketId;
  final String ticketStatus;
  final String title;
  final String beforeDate;
  final String date;
  final double widthStatusContainer;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            ///// request id
            Text(
              ticketId,
              style: AppStyles.poppinsRegularStyle14(color: AppColors.grey3),
            ),
            Container(
              height: 24.0,
              width: widthStatusContainer,
              alignment: Alignment.center,
              padding: const EdgeInsetsDirectional.symmetric(
                  vertical: 4.0, horizontal: 5.0),
              decoration: BoxDecoration(
                color: AppColors.orange.withOpacity(0.22),
                borderRadius: const BorderRadius.all(Radius.circular(2.0)),
              ),
              child: Text(
                ticketStatus,
                style: AppStyles.poppinsRegularStyle14(
                    fontSize: 12.0, color: AppColors.redColor),
              ), // ticket status
            ),
          ],
        ),
        const SizedBox(
          height: 15.0,
        ),
        Text(
          title,
          style: AppStyles.poppinsMediumStyle14,
        ),
        const SizedBox(
          height: 20.0,
        ),
        Row(
          children: [
            Text(
              beforeDate,
              style: AppStyles.poppinsRegularStyle12(color: AppColors.black),
            ),
            Text(
              date,
              textDirection: TextDirection.ltr,
              style: AppStyles.poppinsRegularStyle12(color: AppColors.black),
            ),
          ],
        ),
      ],
    );
  }
}
