import 'package:conditional_builder_null_safety/conditional_builder_null_safety.dart';
import 'package:csm_app/controllers/contracts/contracts_controller.dart';
import 'package:csm_app/data/models/contract_model.dart';
import 'package:csm_app/view/widgets/assets_contracts_widgets/contracts_list.dart';
import 'package:csm_app/view/widgets/assets_contracts_widgets/empty_contracts.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:skeletonizer/skeletonizer.dart';
import '../../../../data/data_source/static/lists/lists.dart';
import '../../widgets/custom_appbar.dart';

class MyContractsScreen extends StatelessWidget {
  const MyContractsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBar(
        title: '192'.tr,
      ),
      body: Padding(
        padding: const EdgeInsetsDirectional.all(10.0),
        /*--------- List of Assets --------*/
        child: GetBuilder<ContractsControllerImp>(
          builder: (controller) {
            List<ContractData> contractsList = [];
            if (controller.contractsList.isNotEmpty) {
              contractsList = controller.contractsList;
            }
            return ConditionalBuilder(
              condition:
                  contractsList.isNotEmpty || controller.contractsLoading,
              builder: (context) {
                return Skeletonizer(
                  enabled: controller.contractsLoading,
                  child: ContractsList(
                    contractsList:
                        controller.contractsLoading && contractsList.isEmpty
                            ? dummyContractsList
                            : contractsList,
                    scrollDirection: Axis.vertical,
                  ),
                );
              },
              fallback: (context) {
                return const EmptyContracts();
              },
            );
          },
        ),
      ),
    );
  }
}

////////////////////////////////////////////////
