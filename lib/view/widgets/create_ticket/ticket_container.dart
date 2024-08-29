import 'package:csm_app/view/widgets/create_ticket/ticket_column.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../core/utils/app_colors.dart';

class TicketContainer extends StatelessWidget {
  const TicketContainer({
    super.key,
    required this.beforeDate,
    required this.widthStatusContainer,
    required this.onTab,
    required this.guiId,
    required this.status,
    required this.description,
    required this.openedDate,
    this.createdFrom,
    this.digitalItemName,
    required this.ticketType,
  });

  final String beforeDate;
  final double widthStatusContainer;
  final void Function()? onTab;
  final String? guiId;
  final String? status;
  final String? description;
  final String? openedDate;
  final String? createdFrom;
  final String? digitalItemName;
  final String? ticketType;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTab,
      child: Card(
        elevation: 0.0,
        child: AnimatedContainer(
          curve: Curves.easeInOut,
          // make it takes the height of its components.
          height: Get.height * 0.19, //156
          padding: const EdgeInsetsDirectional.symmetric(
            horizontal: 18.0,
            vertical: 20.0,
          ),
          // equal to MediaQuery.of(context).size.width
          width: Get.width / 1.25,
          duration: const Duration(milliseconds: 350),
          decoration: BoxDecoration(
            color: AppColors.white,
            borderRadius: const BorderRadius.all(Radius.circular(8.0)),
            boxShadow: [
              BoxShadow(
                color: Colors.grey.withOpacity(0.1),
                // Shadow color //grey.withOpacity(0.2)
                spreadRadius: 3,
                // Spread radius
                blurRadius: 5,
              ),
            ],
          ),
          child: TicketColumn(
            ticketType: ticketType,
            digitalItemName: digitalItemName,
            createdFrom: createdFrom,
            beforeDate: beforeDate,
            widthStatusContainer: widthStatusContainer,
            guiId: guiId,
            status: status,
            openedDate: openedDate,
            description: description,
          ),
        ),
      ),
    );
  }
}
