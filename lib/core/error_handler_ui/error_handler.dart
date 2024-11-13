import 'package:csm_app/core/error_handler_ui/error_widget_app.dart';
import 'package:flutter/material.dart';

class ErrorHandler {
  static void handleFlutterError(FlutterErrorDetails details) {
    FlutterError.dumpErrorToConsole(details);
    runApp(ErrorWidgetApp(errorDetails: details));
  }
}