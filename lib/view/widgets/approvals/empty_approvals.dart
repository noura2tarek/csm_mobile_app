import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../empty_data_widget.dart';

class EmptyApprovals extends StatelessWidget {
  const EmptyApprovals({super.key});

  @override
  Widget build(BuildContext context) {
    return EmptyData(
      text: '102'.tr,
    );
  }
}
