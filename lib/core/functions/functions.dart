import 'dart:math';
import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import '../utils/app_colors.dart';
import 'package:intl/intl.dart' as intl;
import 'package:basic_utils/basic_utils.dart';

//Public methods
/*  ------- Get file size method -------- */
String getFileSizeString({required int bytes, int decimals = 0}) {
  const suffixes = ["B", "KB", "MB", "GB", "TB"];
  var i = (log(bytes) / log(1024)).floor();
  return ((bytes / pow(1024, i)).toStringAsFixed(decimals)) + suffixes[i];
}

/*  ------- Pick file  -------- */
Future<PlatformFile?> pickFile() async {
  FilePickerResult? result = await FilePicker.platform.pickFiles(
    allowMultiple: false,
    allowedExtensions: ['jpg', 'png', 'pdf', 'doc'],
    type: FileType.custom,
  );

  if (result != null) {
    PlatformFile file = result.files.first;
    return file;
  } else {
    //user canceled the picker
    return null;
  }
}

/*  ------- Remove File attachment -------- */
removeFile({required List pickedFiles, required int index}) {
  pickedFiles.remove(pickedFiles[index]);
}

/* --------- Toast -------- */
void showToast({
  required String message,
  required ToastStates state,
}) {
  Fluttertoast.showToast(
    msg: message,
    toastLength: Toast.LENGTH_SHORT,
    gravity: ToastGravity.BOTTOM,
    timeInSecForIosWeb: 2,
    backgroundColor: chooseToastColor(state),
    textColor: AppColors.lightWhite,
    fontSize: 17.0,
  );
}

enum ToastStates { SUCCESS, WARNING, ERROR, NOTIFY }

Color chooseToastColor(ToastStates state) {
  late Color color;
  switch (state) {
    case ToastStates.SUCCESS:
      color = Colors.green;
      break;
    case ToastStates.WARNING:
      color = Colors.amber;
      break;
    case ToastStates.ERROR:
      color = Colors.red;
      break;
    case ToastStates.NOTIFY:
      color = Colors.grey;
      break;
  }
  return color;
}

// format date method
String formatDate(String date) {
  DateTime dateWithTime = DateTime.parse(date);
  var dateFormat = intl.DateFormat.yMMMd();

  var dateString = dateFormat.add_jm().format(dateWithTime);
  return dateString;
}

// capitalize
String capitalize(String value) {
  String cValue = StringUtils.capitalize(value);
  return cValue;
}