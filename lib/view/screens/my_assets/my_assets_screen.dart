import 'package:conditional_builder_null_safety/conditional_builder_null_safety.dart';
import 'package:csm_app/controllers/assets/assets_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:skeletonizer/skeletonizer.dart';
import '../../../data/data_source/static/lists/lists.dart';
import '../../../data/models/asset_model.dart';
import '../../widgets/assets_contracts_widgets/assets_list.dart';
import '../../widgets/assets_contracts_widgets/empty_assets.dart';
import '../../widgets/custom_appbar.dart';

class MyAssetsScreen extends StatelessWidget {
  const MyAssetsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBar(
        title: '190'.tr,
      ),
      body: Padding(
        padding: const EdgeInsetsDirectional.all(10.0),
        /*--------- List of Assets --------*/
        child: GetBuilder<AssetsControllerImp>(
          builder: (controller) {
            List<AssetData> assetsList = [];
            if (controller.assetsList.isNotEmpty) {
              assetsList = controller.assetsList;
            }
            return ConditionalBuilder(
              condition: assetsList.isNotEmpty || controller.assetsLoading,
              builder: (context) {
                return Skeletonizer(
                  enabled: controller.assetsLoading,
                  child: AssetsList(
                    assetsList:
                    controller.assetsLoading && assetsList.isEmpty
                        ? dummyAssetsList
                        : assetsList,
                    scrollDirection: Axis.vertical,
                  ),
                );
              },
              fallback: (context) {
                return const EmptyAssets();
              },
            );
          },
        ),
      ),
    );
  }
}
////////////////////////////////////////////////
