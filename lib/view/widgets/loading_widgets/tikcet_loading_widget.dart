import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:shimmer/shimmer.dart';
import '../../../core/utils/app_colors.dart';

class TicketsLoadingHorizontalWidget extends StatelessWidget {
  const TicketsLoadingHorizontalWidget({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Shimmer.fromColors(
      baseColor: Colors.grey.shade300,
      highlightColor: Colors.grey.shade100,
      enabled: true,
      child: SizedBox(
        height: Get.height * 0.19, //140
        child: ListView.separated(
          scrollDirection: Axis.horizontal,
          shrinkWrap: true,
          itemBuilder: (context, index) {
            return Container(
              height: Get.height * 0.19,
              padding: const EdgeInsetsDirectional.symmetric(
                horizontal: 18.0,
                vertical: 20.0,
              ),
              width: Get.width / 1.25,
              decoration: BoxDecoration(
                color: AppColors.white,
                borderRadius: const BorderRadius.all(Radius.circular(8.0)),
                boxShadow: [
                  BoxShadow(
                    color: Colors.grey.withOpacity(0.1),
                    // Spread radius
                    spreadRadius: 3,
                    blurRadius: 5,
                  ),
                ],
              ),
            );
          },
          separatorBuilder: (context, index) {
            return const SizedBox(
              width: 7.0,
            );
          },
          itemCount: 5,
        ),
      ),
    );
  }
}

class TicketsLoadingVerticalWidget extends StatelessWidget {
  const TicketsLoadingVerticalWidget({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Shimmer.fromColors(
      baseColor: Colors.grey.shade300,
      highlightColor: Colors.grey.shade100,
      enabled: true,
      child: ListView.separated(
        scrollDirection: Axis.vertical,
        shrinkWrap: true,
        physics: const NeverScrollableScrollPhysics(),
        itemBuilder: (context, index) {
          return Container(
            height: Get.height * 0.19,
            padding: const EdgeInsetsDirectional.symmetric(
              horizontal: 18.0,
              vertical: 20.0,
            ),
            width: Get.width / 1.25,
            decoration: BoxDecoration(
              color: AppColors.white,
              borderRadius: const BorderRadius.all(Radius.circular(8.0)),
              boxShadow: [
                BoxShadow(
                  color: Colors.grey.withOpacity(0.1),
                  // Spread radius
                  spreadRadius: 3,
                  blurRadius: 5,
                ),
              ],
            ),
          );
        },
        separatorBuilder: (context, index) {
          return const SizedBox(
            height: 7.0,
          );
        },
        itemCount: 5,
      ),
    );
  }
}