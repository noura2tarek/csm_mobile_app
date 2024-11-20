import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../core/utils/app_colors.dart';
import '../../../core/utils/app_images.dart';
import '../knowledge_Base/knowledge_text.dart';
import 'custom_date_row.dart';
import 'custom_description_text.dart';


class CustomCard extends StatelessWidget {
  const CustomCard({
    super.key,
    required this.onTab,
    this.topPadding,
    required this.summary,
    required this.subTitle,
    required this.date,
    this.isAnnouncement = true,
  });

  final double? topPadding;
  final String? summary;
  final String? subTitle;
  final String? date;
  final bool isAnnouncement;
  final void Function()? onTab;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTab,
      child: Card(
        elevation: 0.0,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(8.0),
          side: const BorderSide(
            color: AppColors.grey,
            width: 1.0,
          ),
        ),
        margin: EdgeInsetsDirectional.only(
          bottom: 10.0,
          top: topPadding ?? 0.0,
        ),
        child: Container(
          height: Get.height * 0.18,
          padding: const EdgeInsetsDirectional.symmetric(
            horizontal: 10.0,
            vertical: 10.0,
          ),
          width: Get.width,
          decoration: BoxDecoration(
            color: AppColors.white.withOpacity(0.8),
            borderRadius: const BorderRadius.all(Radius.circular(8.0)),
            boxShadow: [
              BoxShadow(
                color: Colors.grey.withOpacity(0.2),
                // Spread radius
                spreadRadius: 3,
                blurRadius: 4,
              ),
            ],
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              //-- First row --//
              Row(
                children: [
                  Padding(
                    padding: const EdgeInsetsDirectional.only(end: 6.0),
                    child: Image.asset(
                      Assets.imagesAnnouncementIcon,
                      height: 30.0,
                      width: 30.0,
                      color: AppColors.primaryColor,
                    ),
                  ),
                  Expanded(
                    child: Text(
                      '73'.tr,
                      style: Theme.of(context).textTheme.bodyMedium!.copyWith(
                          fontWeight: FontWeight.bold, fontSize: 16.0),
                    ),
                  ),
                ],
              ),
              const SizedBox(
                height: 10.0,
              ),
              //-- Summary Text --//
              KnowledgeText(text: summary),
              const SizedBox(
                height: 5.0,
              ),
              //-- Description text --//
              Expanded(
                child: CustomDescriptionText(
                  subTitle: subTitle ?? "",
                ),
              ),
              //--  Created from text --//
              if (date != null) CustomDateText(date: date ?? ""),
            ],
          ),
        ),
      ),
    );
  }
}
