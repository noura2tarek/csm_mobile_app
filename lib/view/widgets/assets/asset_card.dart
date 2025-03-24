import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../core/utils/app_colors.dart';
import '../../../data/models/asset_model.dart';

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
        height: Get.height * 0.19,
        padding: const EdgeInsetsDirectional.all(15.0),
        // equal to MediaQuery.of(context).size.width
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
          spacing: 14,
          children: [
            //-- First row --//
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                //-- Asset guiId --//
                Text(
                  asset.guiId ?? "NA",
                  style: Theme.of(context).textTheme.bodySmall!.copyWith(
                        fontSize: 14.0,
                        color: AppColors.grey3,
                      ),
                ),
              ],
            ),
            //-- Asset description or asset name text --//
            Text(
              asset.assetName ?? "",
              overflow: TextOverflow.ellipsis,
              maxLines: 1,
              style: Theme.of(context)
                  .textTheme
                  .bodySmall!
                  .copyWith(fontWeight: FontWeight.w500, fontSize: 14.0),
            ),

            //---- Supported text row ----//
            if (asset.supported != null)
              Row(
                children: [
                  Text(
                    'Supported: ',
                    style: Theme.of(context)
                        .textTheme
                        .bodySmall
                        ?.copyWith(fontSize: 12),
                  ),
                  Text(
                    asset.supported ?? "",
                    overflow: TextOverflow.ellipsis,
                    maxLines: 1,
                    style: Theme.of(context)
                        .textTheme
                        .bodySmall
                        ?.copyWith(fontSize: 12),
                  ),
                ],
              ),
            //---- Asset Type text row ----//
            if (asset.assetType != null)
              Row(
                children: [
                  Text(
                    'Asset Type: ',
                    style: Theme.of(context)
                        .textTheme
                        .bodySmall
                        ?.copyWith(fontSize: 12),
                  ),
                  Text(
                    asset.assetType ?? "",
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
