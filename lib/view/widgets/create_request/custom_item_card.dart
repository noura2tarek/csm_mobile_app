import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../core/utils/app_colors.dart';
import '../../../data/models/item_model.dart';

class CustomItemCard extends StatelessWidget {
  const CustomItemCard(
      {super.key, required this.onTab, required this.itemModel});

  final ItemData itemModel;
  final void Function()? onTab;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTab,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.start,
        children: [
          Card(
            elevation: 0.0,
            child: Container(
              // equal to MediaQuery.size.width
              width: Get.width * 0.44,
              height: Get.height * 0.7,
              padding: const EdgeInsetsDirectional.symmetric(
                horizontal: 10.0,
                vertical: 10.0,
              ),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(4.0),
                border: Border.all(color: AppColors.grey),
                color: AppColors.white,
                boxShadow: [
                  BoxShadow(
                    color: Colors.grey.withOpacity(0.2),
                    // Shadow color //grey.withOpacity(0.2)
                    spreadRadius: 2,
                    // Spread radius
                    blurRadius: 4,
                  ),
                ],
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  itemModel.itemIcon != null
                      ? Image.network(
                          itemModel.itemIcon ??
                              "https://upload.wikimedia.org/wikipedia/commons/thumb/b/b1/Grey_background.jpg/424px-Grey_background.jpg?20140113173544",
                          height: 57.0,
                          width: 62.0,
                          fit: BoxFit.cover,
                          alignment: Alignment.topLeft,
                        )
                      : Container(
                          height: 57.0,
                          width: 62.0,
                          color: AppColors.grey2,
                        ),
                  // item name
                  Text(
                    itemModel.catalogItemName,
                    textDirection: TextDirection.ltr,
                    style: Theme.of(context).textTheme.bodyMedium!.copyWith(
                        fontWeight: FontWeight.w500,
                        fontSize: 16.0,
                        color: AppColors.black),
                  ),
                  Padding(
                    padding: const EdgeInsetsDirectional.symmetric(vertical: 2.0),
                    child: Text(
                      itemModel.description ?? "Item Description",
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      textDirection: TextDirection.ltr,
                      style: Theme.of(context)
                          .textTheme
                          .bodySmall!
                          .copyWith(color: AppColors.grey2),
                    ),
                  ),
                  Row(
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
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
