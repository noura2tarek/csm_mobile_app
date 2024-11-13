import 'package:csm_app/core/utils/app_strings_en.dart';
import 'package:flutter/material.dart';
import '../utils/app_colors.dart';
import '../utils/app_styles.dart';

class CustomErrorScreen extends StatelessWidget {
  const CustomErrorScreen({super.key, required this.errorMessage});

  final String errorMessage;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: AppColors.primaryColor,
        centerTitle: true,
        titleTextStyle: AppStyles.mediumStyle18,
        title: const Text(AppStringsEn.errorOccurred),
        elevation: 4.0,
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(
              Icons.error,
              color: AppColors.redColor,
              size: 50.0,
            ),
            const SizedBox(
              height: 15.0,
            ),
            Text(
              AppStringsEn.somethingWentWrong,
              style: Theme.of(context).textTheme.headlineSmall,
            ),
            const SizedBox(
              height: 8.0,
            ),
            Text(
              errorMessage,
              textAlign: TextAlign.center,
            ),
            const SizedBox(
              height: 8.0,
            ),
            const Padding(
              padding: EdgeInsetsDirectional.symmetric(horizontal: 15.0),
              child: Text(
                AppStringsEn.pleaseWaitUntilError,
                textAlign: TextAlign.center,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
