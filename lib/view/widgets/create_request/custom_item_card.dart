import 'package:flutter/material.dart';
import 'package:flutter_rating_bar/flutter_rating_bar.dart';
import 'package:get/get.dart';
import '../../../core/utils/app_colors.dart';
import '../../../core/utils/app_routes.dart';

class CustomItemCard extends StatelessWidget {
  const CustomItemCard(
      {super.key,
      required this.itemPhoto,
      required this.itemName,
      required this.itemDescription,
      required this.itemPrice,
      this.itemRating = 0.0, required this.onTab});
  final String itemPhoto;
  final String itemName;
  final String itemDescription;
  final double itemPrice;
  final void Function()? onTab;
  final double itemRating;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTab,
      child: Card(
        elevation: 0.0,
        child: Container(
          width: MediaQuery.of(context).size.width * 0.44,
          height: 400.0,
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
              Image.asset(
                itemPhoto,
                height: 57.0,
                width: 62.0,
                fit: BoxFit.cover,
              ),

              // item name
              Text(
                itemName,
                style: Theme.of(context).textTheme.bodyMedium!.copyWith(
                    fontWeight: FontWeight.w500,
                    fontSize: 16.0,
                    color: AppColors.black),
              ),
              Padding(
                padding: const EdgeInsetsDirectional.symmetric(vertical: 2.0),
                child: Text(
                  itemDescription,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: Theme.of(context)
                      .textTheme
                      .bodySmall!
                      .copyWith(color: AppColors.grey2),
                ),
              ),
              Row(
                children: [
                  Text(
                    "$itemPrice",
                    style: Theme.of(context).textTheme.displaySmall,
                  ),
                  Text(
                    "USD",
                    style: Theme.of(context).textTheme.displaySmall,
                  ),
                ],
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    "(3)",
                    style: Theme.of(context).textTheme.bodySmall,
                  ),
                  // item rating
                  RatingBar.builder(
                    initialRating: itemRating,
                    minRating: 1,
                    direction: Axis.horizontal,
                    allowHalfRating: true,
                    itemCount: 5,
                    itemSize: 14.0,
                    itemPadding: EdgeInsets.zero,
                    itemBuilder: (context, _) => const Icon(
                      Icons.star,
                      color: Colors.amber,
                      size: 9.0,
                    ),
                    onRatingUpdate: (rating) {
                      print(rating);
                    },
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
