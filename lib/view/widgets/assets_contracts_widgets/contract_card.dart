import 'package:csm_app/core/utils/app_colors.dart';
import 'package:csm_app/view/widgets/create_ticket/ticket_status_container.dart';
import 'package:csm_app/view/widgets/my_divider.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../data/models/contract_model.dart';
import '../custom_id_text.dart';

class ContractCard extends StatelessWidget {
  const ContractCard({
    super.key,
    required this.contract,
  });

  final ContractData contract;

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 0.0,
      child: Container(
        height: Get.height * 0.18,
        padding: const EdgeInsetsDirectional.all(15.0),
        width: Get.width / 1.23,
        decoration: BoxDecoration(
          color: AppColors.white,
          borderRadius: const BorderRadius.all(
            Radius.circular(8.0),
          ),
          boxShadow: [
            BoxShadow(
              color: AppColors.grey.withValues(alpha: 0.2),
              spreadRadius: 3,
              blurRadius: 5,
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            //-------- Title and status row ------------//
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                CustomIdText(id: contract.guiId ?? ""),
                TicketStatusContainer(
                  status: contract.status,
                ),
              ],
            ),
            const SizedBox(
              height: 8.0,
            ),
            // Contract name or id
            Text(
              '${'196'.tr} ${contract.contractId}',
              overflow: TextOverflow.ellipsis,
              maxLines: 1,
              style: Theme.of(context).textTheme.bodySmall!.copyWith(
                    fontWeight: FontWeight.w500,
                    fontSize: 13.0,
                  ),
            ),
            // Divider
            const Padding(
              padding: EdgeInsets.symmetric(vertical: 4.0),
              child: MyDivider(
                horizontalPadding: 1,
              ),
            ),
            //----- Start & end date -- period row -----//
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                // dates row
                Row(
                  children: [
                    Text(
                      '${contract.startDate}',
                      overflow: TextOverflow.ellipsis,
                      maxLines: 1,
                      style: Theme.of(context).textTheme.bodySmall!.copyWith(
                            fontWeight: FontWeight.w500,
                            fontSize: 13.0,
                          ),
                    ),
                    Text(
                      ' ${'197'.tr} ',
                      style: Theme.of(context).textTheme.bodySmall!.copyWith(
                            fontWeight: FontWeight.w500,
                            fontSize: 13.0,
                          ),
                    ),
                    Text(
                      '${contract.expirationDate}',
                      overflow: TextOverflow.ellipsis,
                      maxLines: 1,
                      style: Theme.of(context).textTheme.bodySmall!.copyWith(
                            fontWeight: FontWeight.w500,
                            fontSize: 13.0,
                          ),
                    ),
                  ],
                ),
                Text(
                  textDirection: TextDirection.ltr,
                  contract.period ?? "",
                  overflow: TextOverflow.ellipsis,
                  maxLines: 1,
                  style: Theme.of(context)
                      .textTheme
                      .bodySmall
                      ?.copyWith(fontSize: 12),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

/////////////////////////////////////////////////
class CustomContractColumn extends StatelessWidget {
  const CustomContractColumn({
    super.key,
    required this.title,
    required this.subTitle,
  });

  final String title;
  final String subTitle;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: Theme.of(context).textTheme.bodySmall?.copyWith(fontSize: 12),
        ),
        const SizedBox(
          height: 5,
        ),
        Text(
          subTitle,
          overflow: TextOverflow.ellipsis,
          maxLines: 1,
          style: Theme.of(context).textTheme.bodySmall?.copyWith(fontSize: 12),
        ),
      ],
    );
  }
}
