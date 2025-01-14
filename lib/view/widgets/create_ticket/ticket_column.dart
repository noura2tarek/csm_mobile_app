import 'package:csm_app/view/widgets/create_ticket/ticket_status_container.dart';
import 'package:flutter/material.dart';
import '../../../core/functions/functions.dart';
import '../../../core/utils/app_colors.dart';
import '../ann_outage_widgets/custom_date_row.dart';

class TicketColumn extends StatelessWidget {
  const TicketColumn({
    super.key,
    this.digitalItemName,
    this.createdFrom,
    this.isOpenedVisible = false,
    required this.beforeDate,
    required this.guiId,
    required this.status,
    required this.description,
    required this.openedDate,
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
            TicketStatusContainer(
              status: status,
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
            maxLines: 1,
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
                openedDate != null ? formatDate(openedDate!) : "NA",
                // keep text direction in left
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
          CustomDateText(
            date: createdFrom ?? "NA",
          ),
      ],
    );
  }
}
