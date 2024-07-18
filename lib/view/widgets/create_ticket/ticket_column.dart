import 'package:flutter/material.dart';
import '../../../core/utils/app_colors.dart';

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
              style: Theme.of(context).textTheme.bodySmall!.copyWith(fontSize: 14.0, color: AppColors.grey3),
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
                style: Theme.of(context).textTheme.bodySmall!.copyWith(color: AppColors.redColor),
              ), // ticket status
            ),
          ],
        ),
        const SizedBox(
          height: 15.0,
        ),
        Text(
          title,
          style:  Theme.of(context).textTheme.bodySmall!.copyWith(fontWeight: FontWeight.w500, fontSize: 14.0),
        ),
        const SizedBox(
          height: 20.0,
        ),
        Row(
          children: [
            Text(
              beforeDate,
              style: Theme.of(context).textTheme.bodySmall,
            ),
            Text(
              date,
              textDirection: TextDirection.ltr,
              style: Theme.of(context).textTheme.bodySmall,
            ),
          ],
        ),
      ],
    );
  }
}
