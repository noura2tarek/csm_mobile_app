import 'package:csm_app/data/models/contract_model.dart';
import 'package:csm_app/view/widgets/assets_contracts_widgets/contract_card.dart';
import 'package:flutter/material.dart';

class ContractsList extends StatelessWidget {
  const ContractsList({
    super.key,
    required this.contractsList,
    this.scrollDirection = Axis.horizontal,
  });

  final List<ContractData> contractsList;
  final Axis scrollDirection;

  @override
  Widget build(BuildContext context) {
    return ListView.separated(
      scrollDirection: scrollDirection,
      itemCount: (scrollDirection == Axis.horizontal)
          ? (contractsList.length >= 4)
              ? (contractsList.length * 0.5).round()
              : contractsList.length
          : contractsList.length,
      itemBuilder: (context, index) {
        ContractData contract = contractsList[index];
        //-- Contract Card
        return ContractCard(contract: contract);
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
