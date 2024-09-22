import 'package:flutter/material.dart';
import 'package:shimmer/shimmer.dart';
import '../../../core/utils/app_colors.dart';
import '../my_divider.dart';

class IssueLoadingWidget extends StatelessWidget {
  const IssueLoadingWidget({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Shimmer.fromColors(
      baseColor: Colors.grey.shade300,
      highlightColor: Colors.grey.shade100,
      enabled: true,
      child: Padding(
        padding: const EdgeInsetsDirectional.all(12.0),
        /*----------- Issues list of sub category ----------*/
        child: ListView.separated(
          itemCount: 3,
          scrollDirection: Axis.vertical,
          itemBuilder: (context, index) {
            /*-------- Issue loading card  -------*/
            return Container(
              height: 40.0,
              width: double.infinity,
              color: AppColors.white,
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
        ),
      ),
    );
  }
}
