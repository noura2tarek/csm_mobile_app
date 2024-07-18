import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../core/utils/app_colors.dart';

class AnnouncementsScreen extends StatelessWidget {
  const AnnouncementsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsetsDirectional.symmetric(
          horizontal: 10.0, vertical: 10.0),
      child: ListView.builder(
        scrollDirection: Axis.vertical,
        itemBuilder: (context, index) {
          return  Card(
            margin: const EdgeInsetsDirectional.only(bottom: 10.0),
            color: AppColors.lightWhite,
            child: Padding(
              padding: const EdgeInsetsDirectional.all(15.0),
              child: RichText(
                text: TextSpan(
                  children: <TextSpan>[
                    TextSpan(
                        text: '73'.tr,
                        style: Theme.of(context).textTheme.bodyMedium!.copyWith(fontWeight: FontWeight.bold, fontSize: 16.0),
                    ),
                     TextSpan(
                      text: '\nSummary, Description',
                      style: Theme.of(context).textTheme.bodyMedium!.copyWith(fontSize: 16.0)),
                  ],
                ),
              ),
            ),
          );
        },
        // change the count according to the list of tickets
        itemCount: 2,
      ),
    );
  }
}
