import 'dart:io';
import 'dart:math' as math;
import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:get/get.dart';
import 'package:path_provider/path_provider.dart';
import '../../view/widgets/default_snack_bar.dart';
import '../utils/app_colors.dart';
import 'package:intl/intl.dart' as intl;
import 'package:basic_utils/basic_utils.dart';

//Public methods
/*  ------- Get file size method -------- */
String getFileSizeString({required int bytes, int decimals = 0}) {
  const suffixes = ["B", "KB", "MB", "GB", "TB"];
  var i = (math.log(bytes) / math.log(1024)).floor();
  return ((bytes / math.pow(1024, i)).toStringAsFixed(decimals)) + suffixes[i];
}

/*  ------- Pick file -------- */
Future<PlatformFile?> pickFile() async {
  FilePickerResult? result = await FilePicker.platform.pickFiles(
    allowMultiple: false,
    //allowedExtensions: ,
    //['jpg', 'png', 'pdf', 'doc']
    type: FileType.any,
  );

  if (result != null) {
    PlatformFile file = result.files.first;
    return file;
  } else {
    //user canceled the picker
    return null;
  }
}

/*  ------- Pick file Attachment -------- */
pickFileAttachment(
    {required RxList<PlatformFile> pickedFiles,
    required RxList<String> filesSizes,
    required bool attachEnabled}) {
  pickFile().then((file) async {
    if (file != null) {
      if (!(file.size >= 5000000)) {
        String formattedSize = getFileSizeString(bytes: file.size);
        pickedFiles.add(file);
        filesSizes.add(formattedSize);
        //-- To make the user pick maximum 3 files at a time --//
        // if(pickedFiles.length == 3) {
        //   attachEnabled = false;
        // }
      } else {
        // show snack bar to notify the user
        defaultSnackBar(
            message: '148'.tr, color: chooseToastColor(ToastStates.ERROR));
      }
    }
  });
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

/* --------- Choose Toast Color -------- */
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

//--  get path --//
Future<String?>? getPath() async {
  Directory? directory;
  try {
    if (Platform.isIOS) {
      directory = await getApplicationDocumentsDirectory();
      return directory.path;
    } else {
      directory = await getExternalStorageDirectory();
      return directory?.path;
    }
    // ignore: empty_catches
  } catch (e) {
    //log(e.toString());
  }
  return null;
}

//-- Get download path method --//
Future<String?> getDownloadPath() async {
  Directory? directory;

  try {
    if (Platform.isIOS) {
      directory = await getApplicationDocumentsDirectory();
    } else {
      directory = Directory('/storage/emulated/0/Download');
      //storage/emulated/0/Download/Tue Sep 10 2024preview.jpg
      // Put file in global download folder, if for an unknown reason it didn't exist, we fallback
      // ignore: avoid_slow_async_io
      if (!await directory.exists()) {
        directory =
            await getApplicationDocumentsDirectory(); //getExternalStorageDirectory
      }
    }
    // ignore: empty_catches
  } catch (err) {}
  return directory?.path; //  directory?.path;
}
