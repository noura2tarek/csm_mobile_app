import 'package:flutter/material.dart';
import '../../../core/utils/app_colors.dart';
import '../../../core/utils/app_styles.dart';

class TicketContainer extends StatelessWidget {
  const TicketContainer({super.key,
    required this.ticketId,
    required this.ticketStatus,
    required this.title,
    required this.date,
    required this.beforeDate,
    required this.widthStatusContainer,
    required this.onTab});

  final String ticketId;
  final String ticketStatus;
  final String title;
  final String beforeDate;
  final String date;
  final double widthStatusContainer;
  final void Function()? onTab;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTab,
      child: Card(
        child: AnimatedContainer(
          curve: Curves.easeInOut,
          height: 149.0,
          padding: const EdgeInsetsDirectional.symmetric(
            horizontal: 18.0,
            vertical: 20.0,
          ),
          width: MediaQuery
              .of(context)
              .size
              .width / 1.25,
          duration: const Duration(milliseconds: 350),
          decoration: BoxDecoration(
            color: AppColors.white,
            borderRadius: const BorderRadius.all(Radius.circular(8.0)),
            boxShadow: [
              BoxShadow(
                color: Colors.grey.withOpacity(0.2), // Shadow color
                spreadRadius: 2, // Spread radius
                blurRadius: 4, // Blur radius
                offset: const Offset(
                    0, 3), // Offset in x and y axes from the container
              ),
            ],
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  ///// request id
                  Text(
                    ticketId,
                    style:
                    AppStyles.poppinsRegularStyle14(color: AppColors.grey3),
                  ),
                  Container(
                    height: 24.0,
                    width: widthStatusContainer,
                    alignment: Alignment.center,
                    padding: const EdgeInsetsDirectional.symmetric(
                        vertical: 4.0, horizontal: 5.0),
                    decoration: BoxDecoration(
                      color: AppColors.orange.withOpacity(0.22),
                      borderRadius: const BorderRadius.all(
                          Radius.circular(2.0)),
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
                    style:
                    AppStyles.poppinsRegularStyle12(color: AppColors.black),
                  ),
                  Text(
                    date,
                    textDirection:  TextDirection.ltr,
                    style:
                    AppStyles.poppinsRegularStyle12(color: AppColors.black),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
