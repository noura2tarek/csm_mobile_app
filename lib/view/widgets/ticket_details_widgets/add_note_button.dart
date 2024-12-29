import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../controllers/open_tickets/ticket_details_controller.dart';
import '../../../core/utils/app_images.dart';
import '../custom_network_image.dart';
import 'custom_text.dart';

class AddNoteButton extends StatelessWidget {
  const AddNoteButton({
    super.key,
    required this.userImage,
    required this.controller,
  });

  final String userImage;
  final TicketDetailsControllerImp controller;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsetsDirectional.all(10.0),
      child: InkWell(
        onTap: () {
          controller.goToAddNote();
        },
        child: Padding(
          padding: const EdgeInsetsDirectional.all(10.0),
          child: Row(
            children: [
              //--  User Photo  --//
              Container(
                width: 45.75,
                height: 45.75,
                clipBehavior: Clip.antiAliasWithSaveLayer,
                decoration: const BoxDecoration(
                  borderRadius: BorderRadius.all(Radius.circular(45.0)),
                ),
                child: (userImage.isNotEmpty)
                    ? CustomNetworkImage(
                        imageUrl: userImage,
                        height: 45.75,
                        width: 45.75,
                      )
                    : Image.asset(Assets.imagesProfileIcon),
              ),
              const SizedBox(
                width: 15.0,
              ),
              //-- Add note text --//
              CustomText(
                text: '69'.tr,
                fontSize: 16.0,
                startPadding: 0.0,
                bottomPadding: 0.0,
                topPadding: 0.0,
              ),
              const Spacer(),
              Image.asset(Assets.imagesAttachment),
            ],
          ),
        ),
      ),
    );
  }
}
