import 'package:csm_app/core/utils/app_images.dart';
import 'package:flutter/material.dart';
import '../../../core/utils/app_colors.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        // user name
        title: Text(
          "Hello,  Noura",
          style: TextStyle(color: AppColors.white, fontSize: 16.0),
        ),
        leading: Padding(
          padding: const EdgeInsets.only(left: 18.0),
          child: GestureDetector(
            child: Image.asset(
              AppAssets.imagesChat,
              width: 23.0,
              height: 23.0,
            ),
            onTap: () {
              // live chat between client and assignee
            },
          ),
        ),
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 18.0),
            child: GestureDetector(
              onTap: () {
                // navigate to profile screen
              },
              child: Image.asset(
                AppAssets.imagesProfileIcon,
                width: 32.0,
                height: 32.0,
              ),
            ),
          ),
        ],
        bottom: PreferredSize(
          preferredSize: const Size(double.infinity, 60.0),
          child: Container(
            color: AppColors.primaryColor,
          ),
        ),
      ),
    );
  }
}
