import 'package:csm_app/core/functions/functions.dart';
import 'package:csm_app/data/models/announcement_out_model.dart';
import 'package:csm_app/view/widgets/ann_outage_widgets/custom_description_text.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../../core/utils/app_colors.dart';
import '../../../../core/utils/app_images.dart';
import '../../knowledge_Base/knowledge_text.dart';
import '../custom_date_row.dart';
import 'outage_container.dart';

class OutageCard extends StatelessWidget {
  const OutageCard({
    super.key,
    this.outageModel,
    required this.onTab,
    this.topPadding,
  });

  final AnnouncementAndOutData? outageModel;
  final double? topPadding;
  final void Function() onTab;

  @override
  Widget build(BuildContext context) {
    var date = outageModel?.createdFrom;
    String description = outageModel?.description ?? "";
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
          bottom: 12.0,
          top: topPadding ?? 0.0,
        ),
        color: AppColors.lightWhite,
        child: Container(
          height: Get.height * 0.27,
          padding: const EdgeInsetsDirectional.all(14.0),
          width: Get.width,
          decoration: BoxDecoration(
            color: AppColors.white,
            borderRadius: const BorderRadius.all(Radius.circular(8.0)),
            boxShadow: [
              BoxShadow(
                color: Colors.grey,
                spreadRadius: 3,
                blurRadius: 5,
              ),
            ],
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              // First row
              Row(
                children: [
                  Padding(
                    padding: const EdgeInsetsDirectional.only(end: 7.0),
                    child: Image.asset(
                      Assets.imagesOutageIcon,
                      height: 25.0,
                      width: 25.0,
                      color: AppColors.redColor,
                    ),
                  ),
                  Text(
                    '174'.tr,
                    style: Theme.of(context)
                        .textTheme
                        .bodyMedium!
                        .copyWith(fontWeight: FontWeight.bold, fontSize: 16.0),
                  ),
                ],
              ),
              Padding(
                padding: const EdgeInsetsDirectional.symmetric(vertical: 9.0),
                child: OutageContainer(
                  firstColor: AppColors.redColor,
                  secondColor: AppColors.outageColor,
                  text: "${'175'.tr} ${outageModel?.serviceName}",
                ),
              ),
              //-- Summary Text --//
              KnowledgeText(text: capitalize(outageModel?.summary ?? "")),
              //-- Description text --//
              Visibility(
                visible: description.isNotEmpty,
                child: Padding(
                  padding: const EdgeInsetsDirectional.symmetric(vertical: 6.0),
                  child: CustomDescriptionText(
                    subTitle: description,
                  ),
                ),
              ),
              if (date != null && date.isNotEmpty) CustomDateText(date: date),
            ],
          ),
        ),
      ),
    );
  }
}
