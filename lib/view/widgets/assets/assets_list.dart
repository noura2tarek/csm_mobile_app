import 'package:flutter/material.dart';
import '../../../data/models/asset_model.dart';
import 'asset_card.dart';

class AssetsList extends StatelessWidget {
  const AssetsList({
    super.key,
    required this.assetsList,
    this.scrollDirection = Axis.horizontal,
  });

  final List<AssetData> assetsList;
  final Axis scrollDirection;

  @override
  Widget build(BuildContext context) {
    return ListView.separated(
      scrollDirection: scrollDirection,
      itemCount: (scrollDirection == Axis.horizontal)
          ? (assetsList.length >= 4)
              ? (assetsList.length * 0.5).round()
              : assetsList.length
          : assetsList.length,
      itemBuilder: (context, index) {
        AssetData asset = assetsList[index];
        //-- Asset card --//
        return AssetCard(asset: asset);
      },
      separatorBuilder: (context, index) {
        double height = 0;
        double width = 0;
        if (scrollDirection == Axis.horizontal) {
          width = 7;
        } else {
          height = 7;
        }
        return SizedBox(
          width: width,
          height: height,
        );
      },
    );
  }
}
