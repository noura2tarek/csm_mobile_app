import 'package:conditional_builder_null_safety/conditional_builder_null_safety.dart';
import 'package:csm_app/data/models/item_model.dart';
import 'package:csm_app/view/widgets/custom_appBar.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../../../controllers/sub_category_controller.dart';
import '../../../../widgets/create_request/custom_item_card.dart';

class SelectCategoryItemScreen extends StatelessWidget {
  const SelectCategoryItemScreen({super.key});

  @override
  Widget build(BuildContext context) {
    //CreateRequestControllerImp controller = Get.put(CreateRequestControllerImp());
    SubCategoryControllerImp subCatController = Get.find();

    return Scaffold(
      appBar: CustomAppBar(
        title: '66'.tr,
      ),
      body: GetBuilder<SubCategoryControllerImp>(
        builder: (controller) {
          List<ItemData> items = [];
          if (controller.itemsList.isNotEmpty) {
            items = controller.itemsList;
          }
          String sDigitalCategoryId = Get.arguments['sDigitalCategoryId'];
          String sDigitalSubCategoryId = Get.arguments['sDigitalSubCategoryId'];
          return ConditionalBuilder(
            condition: items.isNotEmpty,
            builder: (context) => SingleChildScrollView(
              child: Padding(
                padding: const EdgeInsetsDirectional.all(7.0),
                /*----------- Categories items list  ----------*/
                child: GridView.count(
                  scrollDirection: Axis.vertical,
                  physics: const NeverScrollableScrollPhysics(),
                  shrinkWrap: true,
                  crossAxisCount: 2,
                  mainAxisSpacing: 1.0,
                  crossAxisSpacing: 1.0,
                  children: List.generate(
                    items.length,
                    // customItemCard
                    (index) => CustomItemCard(
                      onTab: () {
                        subCatController.getItemQuestions(
                          itemId: items[index].id,
                          sDigitalCategoryId: sDigitalCategoryId,
                          sDigitalSubCategoryId: sDigitalSubCategoryId,
                        );
                      },
                      itemModel: items[index],
                    ),
                  ),
                ),
              ),
            ),
            fallback: (context) => const Center(
              child: CircularProgressIndicator(),
            ),
          );
        },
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
