import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import '../../../core/utils/app_colors.dart';
import '../../../core/utils/app_images.dart';
import '../../../data/models/item_model.dart';

class CustomItemCard extends StatelessWidget {
  const CustomItemCard(
      {super.key, required this.onTab, required this.itemModel});

  final ItemData itemModel;
  final void Function()? onTab;

  @override
  Widget build(BuildContext context) {
    String description = itemModel.description ?? "";
    return Directionality(
      textDirection: TextDirection.ltr,
      child: InkWell(
        onTap: onTab,
        child: Card(
          elevation: 0.0,
          child: Container(
            // equal to MediaQuery.size.width
            width: Get.width * 0.4,
            height: Get.height * 0.7,
            padding: const EdgeInsetsDirectional.symmetric(
              horizontal: 11.0,
              vertical: 11.0,
            ),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(4.0),
              border: Border.all(color: AppColors.grey),
              color: AppColors.white,
              boxShadow: [
                BoxShadow(
                  color: Colors.grey.withOpacity(0.2),
                  spreadRadius: 2,
                  blurRadius: 4,
                ),
              ],
            ),
            child: SizedBox(
              width: Get.width * 0.4,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  (itemModel.itemIcon != null && itemModel.itemIcon!.isNotEmpty)
                      ? Padding(
                          padding: const EdgeInsetsDirectional.only(top: 5.0),
                          child: CachedNetworkImage(
                            imageUrl: itemModel.itemIcon ?? "",
                            height: 45.0,
                            //57
                            width: 63.0,
                            //62
                            alignment: Alignment.topLeft,
                            placeholder: (context, url) => Container(
                              height: 45.0,
                              width: 63.0,
                              color: AppColors.grey,
                            ),
                            errorWidget: (context, url, error) =>
                                const Icon(Icons.error),
                          ),
                        )
                      : SvgPicture.asset(Assets.imagesGreyPhoto),
                  // --- Item name --- //
                  Padding(
                    padding:
                        const EdgeInsetsDirectional.symmetric(vertical: 3.0),
                    child: Text(
                      itemModel.catalogItemName ?? "",
                      textDirection: TextDirection.ltr,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: Theme.of(context).textTheme.bodyMedium!.copyWith(
                          fontWeight: FontWeight.w500,
                          fontSize: 15.0,
                          color: AppColors.black),
                    ),
                  ),
                  Visibility(
                    visible: description.isNotEmpty,
                    child: Padding(
                      padding:
                          const EdgeInsetsDirectional.symmetric(vertical: 2.0),
                      child: Text(
                        description,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        textDirection: TextDirection.ltr,
                        style: Theme.of(context)
                            .textTheme
                            .bodySmall!
                            .copyWith(color: AppColors.grey2),
                      ),
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsetsDirectional.only(top: 2.0),
                    child: Row(
                      children: [
                        Text(
                          "${itemModel.price}",
                          style: Theme.of(context).textTheme.displaySmall,
                          textDirection: TextDirection.ltr,
                        ),
                        const SizedBox(
                          width: 5.0,
                        ),
                        Text(
                          itemModel.priceUnit?.toUpperCase() ?? "",
                          style: Theme.of(context).textTheme.displaySmall,
                          textDirection: TextDirection.ltr,
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
