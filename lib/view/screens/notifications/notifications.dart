import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../core/utils/app_colors.dart';

class NotificationsScreen extends StatelessWidget {
  const NotificationsScreen({super.key});

  // add strings in strings
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsetsDirectional.only(top: 15.0),
      child: ListView.builder(
        itemBuilder: (context, index) {
          return Card(
            elevation: 0.0,
            margin: const EdgeInsetsDirectional.only(bottom: 15.0, start: 15.0, end: 15.0),
            child: Padding(
              padding: const EdgeInsets.all(0.5),
              child: Container(
                height: Get.height * 0.15, //130
                padding: const EdgeInsetsDirectional.all(18.0),
                decoration: BoxDecoration(
                  color: AppColors.white,
                  borderRadius: const BorderRadius.all(Radius.circular(8.0)),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.grey.withOpacity(0.1),
                      // Shadow color //grey.withOpacity(0.2)
                      spreadRadius: 3,
                      // Spread radius
                      blurRadius: 4,
                    ),
                  ],
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    RichText(
                      text: TextSpan(
                        children: [
                          TextSpan(
                            text: "Your ticket with id is",
                            style: Theme.of(context).textTheme.bodyLarge,
                          ),
                          TextSpan(
                            text: " resolved", // ticket status
                            style: Theme.of(context).textTheme.headlineSmall,
                          ),
                        ],
                      ),
                    ),
                    Text(
                      "Notification Time",
                      style: Theme.of(context).textTheme.titleSmall,
                    ),
                  ],
                ),
              ),
            ),
          );
        },
        itemCount: 4,
      ),
    );
  }
}
