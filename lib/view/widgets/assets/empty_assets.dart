import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../empty_data_widget.dart';

class EmptyAssets extends StatelessWidget {
  const EmptyAssets({super.key});

  @override
  Widget build(BuildContext context) {
    return EmptyData(
      text: '191'.tr,
    );
  }
}
