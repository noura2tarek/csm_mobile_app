import 'package:csm_app/core/utils/app_colors.dart';
import 'package:csm_app/core/utils/app_images.dart';
import 'package:csm_app/core/utils/app_routes.dart';
import 'package:csm_app/view/widgets/custom_appBar.dart';
import 'package:flutter/material.dart';
import 'package:flutter_rating_bar/flutter_rating_bar.dart';
import 'package:get/get.dart';

class SelectCategoryItemScreen extends StatelessWidget {
  const SelectCategoryItemScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBar(
        title: '66'.tr,
      ),
      body: Padding(
        padding: const EdgeInsetsDirectional.all(7.0),
        /*----------- Categories items list from database ----------*/
        child: GridView.count(
          scrollDirection: Axis.vertical,
          crossAxisCount: 2,
          mainAxisSpacing: 1.0,
          crossAxisSpacing: 1.0,
          children: List.generate(
            6,
            (index) => InkWell(
              onTap: () {
                // nav to questions -- create request details screen
                Get.toNamed(AppRoutes.createRequestRoute);
              },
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
                        Assets.imagesItemPhoto,
                        height: 57.0,
                        width: 62.0,
                        fit: BoxFit.cover,
                      ),

                      // item name
                      Text(
                        "Laptop",
                        style: Theme.of(context).textTheme.bodyMedium!.copyWith(
                            fontWeight: FontWeight.w500,
                            fontSize: 16.0,
                            color: AppColors.black),
                      ),
                      Padding(
                        padding: const EdgeInsetsDirectional.symmetric(
                            vertical: 2.0),
                        child: Text(
                          "high-quality",
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: Theme.of(context)
                              .textTheme
                              .bodySmall!
                              .copyWith(color: AppColors.grey2),
                        ),
                      ),
                       Text(
                        "690 USD",
                        style: Theme.of(context).textTheme.displaySmall,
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
                            initialRating: 3,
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
            ),
          ),
        ),
      ),
    );
  }
}

/*
InkWell(
           onTap: () {},
           child: Container(
             width: 183.0,
             height: 215.0,
             padding: EdgeInsetsDirectional.symmetric(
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
                   blurRadius: 7,
                 ),
               ],
             ),
             child: Column(
               crossAxisAlignment: CrossAxisAlignment.start,
               mainAxisAlignment: MainAxisAlignment.spaceAround,
               children: [
                 Image.asset(
                   Assets.imagesItemPhoto,
                   height: 58.0,
                   width: 63.0,
                 ),
                 SizedBox(
                   height: 20.0,
                 ),
                 // item name
                 Text(
                   "Laptop",
                   style: AppStyles.poppinsMediumStyle16(
                       color: AppColors.black),
                 ),
                 Padding(
                   padding:
                       const EdgeInsetsDirectional.symmetric(vertical: 10.0),
                   child: Text(
                     "high-quality, professional ",
                     style: AppStyles.poppinsRegularStyle12(
                       color: AppColors.grey2,
                     ),
                   ),
                 ),
                 Row(
                   mainAxisAlignment: MainAxisAlignment.spaceBetween,
                   children: [
                     // item price
                     Text(
                       "690 USD",
                       style: AppStyles.poppinsSemiBoldStyle14,
                     ),
                     Row(
                       children: [
                         Text(
                           "(3)",
                           style: AppStyles.poppinsRegularStyle12(
                               color: AppColors.black),
                         ),
                         // item rating
                         RatingBar.builder(
                           initialRating: 3,
                           minRating: 1,
                           direction: Axis.horizontal,
                           allowHalfRating: true,
                           itemCount: 5,
                           itemSize: 14.0,
                           itemPadding: EdgeInsets.zero,
                           itemBuilder: (context, _) => Icon(
                             Icons.star,
                             color: Colors.amber,
                             size: 10.0,
                           ),
                           onRatingUpdate: (rating) {
                             print(rating);
                           },
                         ),
                       ],
                     ),
                   ],
                 ),
               ],
             ),
           ),
         ),
         */
