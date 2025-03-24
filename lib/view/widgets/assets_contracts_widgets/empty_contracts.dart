import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../empty_data_widget.dart';

class EmptyContracts extends StatelessWidget {
  const EmptyContracts({super.key});

  @override
  Widget build(BuildContext context) {
    return EmptyData(
      text: '193'.tr,
    );
  }
}
