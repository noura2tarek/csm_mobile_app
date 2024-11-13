import 'package:csm_app/core/error_handler_ui/custom_error_screen.dart';
import 'package:csm_app/core/utils/app_strings_en.dart';
import 'package:flutter/material.dart';

class ErrorWidgetApp extends StatelessWidget {
  const ErrorWidgetApp({super.key, required this.errorDetails});

  final FlutterErrorDetails errorDetails;

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: AppStringsEn.errorWidget,
      home: CustomErrorScreen(errorMessage: errorDetails.exceptionAsString()),
    );
  }
}
