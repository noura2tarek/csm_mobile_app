import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:get/get.dart';
import '../../../core/functions/functions.dart';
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
    this.createdFrom,
    this.isOpenedvisible = false,
  });

  final double widthStatusContainer;
  final String beforeDate;
  final String? guiId;
  final String? status;
  final String? description;
  final String? openedDate;
  final String? createdFrom;
  final bool isOpenedvisible;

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
                status != null ? capitalize(status!) : "Status..",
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
        //-- Ticket description text --//
        Expanded(
          child: Text(
            description ?? 'Ticket Description..',
            overflow: TextOverflow.ellipsis,
            maxLines: 2,
            style: Theme.of(context)
                .textTheme
                .bodySmall!
                .copyWith(fontWeight: FontWeight.w500, fontSize: 14.0),
          ),
        ),
        const SizedBox(
          height: 15.0,
        ),
        //-- Second row --//
        Visibility(
          visible: isOpenedvisible,
          child: Row(
            children: [
              // opened or submitted text
              Text(
                beforeDate,
                style: Theme.of(context).textTheme.bodySmall,
              ),
              Text(
                openedDate != null ? formatDate(openedDate!) : "opened date..",
                textDirection: TextDirection.ltr,
                style: Theme.of(context).textTheme.bodySmall,
              ),
            ],
          ),
        ),
        Visibility(
          visible:
              isOpenedvisible && createdFrom != null && createdFrom!.isNotEmpty,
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
                createdFrom ?? "created date..",
                textDirection: TextDirection.ltr,
                style: Theme.of(context).textTheme.bodySmall,
              ),
            ],
          ),
      ],
    );
  }
}
