import 'package:flutter/material.dart';
import 'package:shimmer/shimmer.dart';
import '../../../core/utils/app_colors.dart';
import '../my_divider.dart';

class CategoryLoadingWidget extends StatelessWidget {
  const CategoryLoadingWidget({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Shimmer.fromColors(
      baseColor: Colors.grey.shade300,
      highlightColor: Colors.grey.shade100,
      enabled: true,
      child: Padding(
        padding: const EdgeInsetsDirectional.all(15.0),
        child: ListView.separated(
          scrollDirection: Axis.vertical,
          itemBuilder: (context, index) {
            return Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                Container(
                  height: 33,
                  width: 33,
                  color: AppColors.white,
                ),
                const SizedBox(
                  width: 10.0,
                ),
                Expanded(
                  child: Container(
                    height: 35.0,
                    decoration: BoxDecoration(
                      color: AppColors.white,
                      borderRadius:
                          const BorderRadius.all(Radius.circular(1.0)),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.grey.withOpacity(0.1),
                          // Spread radius
                          spreadRadius: 3,
                          blurRadius: 5,
                        ),
                      ],
                    ),
                  ),
                ),
                const Icon(
                  Icons.arrow_forward_ios,
                  size: 25.0,
                ),
              ],
            );
          },
          separatorBuilder: (context, index) {
            return const Padding(
              padding: EdgeInsetsDirectional.symmetric(vertical: 7.0),
              child: MyDivider(
                horizontalPadding: 0.0,
              ),
            );
          },
          itemCount: 3,
        ),
      ),
    );
  }
}
