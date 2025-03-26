import 'package:csm_app/core/functions/functions.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../core/utils/app_colors.dart';
import '../../../data/models/asset_model.dart';
import '../custom_id_text.dart';

class AssetCard extends StatelessWidget {
  const AssetCard({
    super.key,
    required this.asset,
  });

  final AssetData asset;

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 0.0,
      child: Container(
        height: Get.height * 0.18,
        padding: const EdgeInsetsDirectional.all(15.0),
        width: Get.width / 1.25,
        decoration: BoxDecoration(
          color: AppColors.white,
          borderRadius: const BorderRadius.all(Radius.circular(8.0)),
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
            //-- asset guid --//
            CustomIdText(id: asset.guiId ?? ""),
            const SizedBox(
              height: 11.0,
            ),
            //-- Asset description or asset name text --//
            Text(
              capitalize(asset.assetName ?? ""),
              overflow: TextOverflow.ellipsis,
              maxLines: 1,
              style: Theme.of(context).textTheme.bodySmall!.copyWith(
                    fontWeight: FontWeight.w500,
                    fontSize: 14.0,
                  ),
            ),
            const SizedBox(
              height: 11.0,
            ),

            //---- Supported text row ----//
            if (asset.supported != null)
              Row(
                children: [
                  Text(
                    '194'.tr,
                    style: Theme.of(context)
                        .textTheme
                        .bodySmall
                        ?.copyWith(fontSize: 13),
                  ),
                  Text(
                    asset.supported ?? "",
                    overflow: TextOverflow.ellipsis,
                    maxLines: 1,
                    style: Theme.of(context)
                        .textTheme
                        .bodySmall
                        ?.copyWith(fontSize: 13),
                  ),
                ],
              ),
            if (asset.supported != null)
             const SizedBox(
               height: 11.0,
             ),
            //---- Asset Type text row ----//
            if (asset.assetType != null)
              Row(
                children: [
                  Text(
                    '195'.tr,
                    style: Theme.of(context)
                        .textTheme
                        .bodySmall
                        ?.copyWith(fontSize: 13),
                  ),
                  Expanded(
                    child: Text(
                      asset.assetType ?? "",
                      overflow: TextOverflow.ellipsis,
                      maxLines: 1,
                      style: Theme.of(context)
                          .textTheme
                          .bodySmall
                          ?.copyWith(fontSize: 13),
                    ),
                  ),
                ],
              ),
          ],
        ),
      ),
    );
  }
}
