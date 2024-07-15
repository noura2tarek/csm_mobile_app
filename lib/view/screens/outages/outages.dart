import 'package:csm_app/core/utils/app_colors.dart';
import 'package:flutter/material.dart';
import '../../widgets/outages/outage_card.dart';

class OutagesScreen extends StatelessWidget {
  const OutagesScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsetsDirectional.symmetric(
          horizontal: 10.0, vertical: 10.0),
      child: ListView.builder(
        scrollDirection: Axis.vertical,
        itemBuilder: (context, index) {
          return const Card(
            margin: EdgeInsetsDirectional.only(bottom: 10.0),
            color: AppColors.lightWhite,
            child: Padding(
              padding: EdgeInsets.all(10.0),
              child: OutageCard(),
            ),
          );
        },
        // change the count according to the list of tickets
        itemCount: 2,
      ),
    );
  }
}

