import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../empty_data_widget.dart';

class EmptyOpenTickets extends StatelessWidget {
  const EmptyOpenTickets({super.key});

  @override
  Widget build(BuildContext context) {
    return EmptyData(
      text: '101'.tr,
    );
  }
}
