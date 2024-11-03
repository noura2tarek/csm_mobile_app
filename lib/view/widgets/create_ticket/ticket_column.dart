import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../core/functions/functions.dart';
import '../../../core/utils/app_colors.dart';

class TicketColumn extends StatelessWidget {
  const TicketColumn({
    super.key,
    required this.beforeDate,
    required this.guiId,
    required this.status,
    required this.description,
    required this.openedDate,
    this.digitalItemName,
    this.createdFrom,
    this.isOpenedVisible = false,
    required this.ticketType,
    required this.summary,
  });

  final String beforeDate;
  final String? guiId;
  final String? status;
  final String description;
  final String summary;
  final String? openedDate;
  final String? digitalItemName;
  final String? createdFrom;
  final bool isOpenedVisible;
  final String? ticketType;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        //-- First row --//
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            //-- Request guiId --//
            Text(
              guiId ?? "NA",
              style: Theme.of(context).textTheme.bodySmall!.copyWith(
                    fontSize: 14.0,
                    color: AppColors.grey3,
                  ),
            ),
            // -- Ticket Status --//
            Container(
              height: 24.0,
              alignment: Alignment.center,
              padding: const EdgeInsetsDirectional.symmetric(
                  vertical: 4.0, horizontal: 8.0),
              decoration: BoxDecoration(
                color: AppColors.orange.withOpacity(0.22),
                borderRadius: const BorderRadius.all(Radius.circular(2.0)),
              ),
              child: Text(
                status != null ? capitalize(status!) : "NA",
                style: Theme.of(context)
                    .textTheme
                    .bodySmall!
                    .copyWith(color: AppColors.redColor, fontSize: 11.0),
              ), // ticket status
            ),
          ],
        ),
        const SizedBox(
          height: 15.0,
        ),
        //-- Ticket description or digital item name text --//
        Expanded(
          child: Text(
            (description.isEmpty && digitalItemName != null)
                ? digitalItemName!.isNotEmpty
                    ? capitalize('${digitalItemName ?? ""} ${ticketType ?? ""}')
                    : capitalize(ticketType ?? " ")
                : capitalize(description),
            overflow: TextOverflow.ellipsis,
            maxLines: 2,
            style: Theme.of(context)
                .textTheme
                .bodySmall!
                .copyWith(fontWeight: FontWeight.w500, fontSize: 14.0),
          ),
        ),
        //--- Second row ---//
        Visibility(
          visible: isOpenedVisible,
          child: Row(
            children: [
              // opened or submitted text
              Text(
                beforeDate,
                style: Theme.of(context).textTheme.bodySmall,
              ),
              // opened date
              Text(
                openedDate != null ? openedDate!.substring(0, 10) : "NA",
                textDirection: TextDirection.ltr,
                style: Theme.of(context).textTheme.bodySmall,
              ),
            ],
          ),
        ),
        Visibility(
          visible:
              isOpenedVisible && createdFrom != null && createdFrom!.isNotEmpty,
          child: const SizedBox(
            height: 10.0,
          ),
        ),

        //-- Third row - created from text --//
        if (createdFrom != null && createdFrom!.isNotEmpty)
          Row(
            children: [
              // created from text
              Text(
                '98'.tr,
                style: Theme.of(context).textTheme.bodySmall,
              ),
              Text(
                createdFrom ?? "NA",
                textDirection: TextDirection.ltr,
                style: Theme.of(context).textTheme.bodySmall,
              ),
            ],
          ),
      ],
    );
  }
}
