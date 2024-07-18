import 'package:csm_app/core/utils/app_strings_en.dart';
import 'package:flutter/material.dart';
import '../../../core/utils/app_colors.dart';

class NotificationsScreen extends StatelessWidget {
  const NotificationsScreen({super.key});

  // add strings in strings
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsetsDirectional.all(18.0),
      child: ListView.builder(
        itemBuilder: (context, index) {
          return SizedBox(
            height: 130.0,
            child: Card(
              color: AppColors.white,
              margin: const EdgeInsetsDirectional.only(bottom: 18.0),
              child: Padding(
                padding: const EdgeInsetsDirectional.all(18.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    RichText(
                      text: TextSpan(
                        children: [
                          TextSpan(
                            text: "Your ticket with ${AppStringsEn.randomId} is",
                            style: Theme.of(context).textTheme.bodyLarge,
                          ),
                          TextSpan(
                            text: " resolved", // ticket status
                            style: Theme.of(context).textTheme.headlineSmall,
                          ),
                        ],
                      ),
                    ),
                    Text("Notification Time", style: Theme.of(context).textTheme.titleSmall,),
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
