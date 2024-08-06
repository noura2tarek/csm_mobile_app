import 'package:basic_utils/basic_utils.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart' as intl;
import '../../../core/utils/app_colors.dart';

class TicketColumn extends StatelessWidget {
  const TicketColumn({
    super.key,
    required this.widthStatusContainer,
    required this.beforeDate,
    required this.guiId,
    required this.status,
    required this.description,
    required this.openedDate,
  });

  final double widthStatusContainer;
  final String beforeDate;
  final String? guiId;
  final String? status;
  final String? description;
  final String? openedDate;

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
              guiId ?? "id loading..",
              style: Theme.of(context)
                  .textTheme
                  .bodySmall!
                  .copyWith(fontSize: 14.0, color: AppColors.grey3),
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
                status != null
                    ? capitalize(status!)
                    : "Status..",
                style: Theme.of(context)
                    .textTheme
                    .bodySmall!
                    .copyWith(color: AppColors.redColor),
              ), // ticket status
            ),
          ],
        ),
        const SizedBox(
          height: 15.0,
        ),
        Text(
          description ?? 'Ticket Description..',
          style: Theme.of(context)
              .textTheme
              .bodySmall!
              .copyWith(fontWeight: FontWeight.w500, fontSize: 14.0),
        ),
        const SizedBox(
          height: 20.0,
        ),
        Row(
          children: [
            // opened or submitted text
            Text(
              beforeDate,
              style: Theme.of(context).textTheme.bodySmall,
            ),
            Text(
              openedDate != null
                  ? formatDate(openedDate!)
                  : "opened date..",
              textDirection: TextDirection.ltr,
              style: Theme.of(context).textTheme.bodySmall,
            ),
          ],
        ),
      ],
    );
  }
}

// format date method
String formatDate(String date) {
  DateTime dateWithTime = DateTime.parse(date);
  var dateFormat = intl.DateFormat.yMMMd();

  var dateString = dateFormat.add_jm().format(dateWithTime);
  return dateString;
}

// capitalize
String capitalize(String value) {
  String cValue = StringUtils.capitalize(value);
  return cValue;
}
