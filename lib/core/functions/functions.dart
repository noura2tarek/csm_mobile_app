import 'dart:io';
import 'dart:math' as math;
import 'package:awesome_dialog/awesome_dialog.dart';
import 'package:csm_app/core/utils/app_colors.dart';
import 'package:dio/dio.dart';
import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:internet_connection_checker/internet_connection_checker.dart';
import 'package:open_file/open_file.dart';
import 'package:path_provider/path_provider.dart';
import 'package:basic_utils/basic_utils.dart';
import '../utils/app_images.dart';
import 'package:intl/intl.dart' as intl;

//Public methods
/*  ------- Get file size method -------- */
String getFileSizeString({required int bytes, int decimals = 0}) {
  const suffixes = ["B", "KB", "MB", "GB"];
  var i = (math.log(bytes) / math.log(1024)).floor();
  return ((bytes / math.pow(1024, i)).toStringAsFixed(decimals)) + suffixes[i];
}

/*  ------- Pick file -------- */
Future<List<PlatformFile>?> pickFile() async {
  FilePickerResult? result = await FilePicker.platform.pickFiles(
    allowMultiple: true,
    // Images and pdf files allowed only
    allowedExtensions: ['jpg', 'png', 'pdf'],
    type: FileType.custom,
  );

  if (result != null) {
    List<PlatformFile> files = result.files;
    return files;
  } else {
    //user canceled the picker
    return null;
  }
}

/*  ------- Pick file Attachment Method -------- */
Future<void> pickFileAttachment(
    {required List<PlatformFile> pickedFiles,
    required List<String> filesSizes,
    required BuildContext context}) async {
  if (pickedFiles.length == 3) {
    // attachEnabled(false);
    // Attach only 3 files warning
    AwesomeDialog(
      context: context,
      dialogType: DialogType.warning,
      animType: AnimType.rightSlide,
      title: 'Warning',
      desc: '149'.tr,
      btnOkOnPress: () {},
    ).show();
    return;
  }
  await pickFile().then((List<PlatformFile>? files) {
    if (files != null) {
      for (var file in files) {
        //the file's size must not exceed 5
        //5000000
        if (!(file.size > 5000000)) {
          //-- To make the user pick maximum 3 files for each note --//
          if (pickedFiles.length < 3) {
            String formattedSize = getFileSizeString(bytes: file.size);
            pickedFiles.add(file);
            filesSizes.add(formattedSize);
          } else if (pickedFiles.length == 3) {
            // Attach only 3 files warning
            AwesomeDialog(
              context: context,
              dialogType: DialogType.warning,
              animType: AnimType.rightSlide,
              title: 'Warning',
              desc: '149'.tr,
              btnOkOnPress: () {},
            ).show();
          }
        } else {
          // show snack bar or dialog to notify the user that the size of the file must not exceed 5 MB
          // defaultSnackBar(
          //     message: '148'.tr, color: chooseToastColor(ToastStates.ERROR));
          AwesomeDialog(
            context: context,
            dialogType: DialogType.warning,
            animType: AnimType.rightSlide,
            title: 'Warning',
            desc: '148'.tr,
            btnOkOnPress: () {},
          ).show();
        }
      }
    }
  });
}

/*  ------- Remove File attachment -------- */
removeFile(
    {required List pickedFiles,
    required List<String> filesSizes,
    required int index}) {
  pickedFiles.remove(pickedFiles[index]);
  filesSizes.removeAt(index);
}

/* --------- Toast -------- */
// void showToast({
//   required String message,
//   required ToastStates state,
// }) {
//   Fluttertoast.showToast(
//     msg: message,
//     toastLength: Toast.LENGTH_SHORT,
//     gravity: ToastGravity.BOTTOM,
//     timeInSecForIosWeb: 2,
//     backgroundColor: chooseToastColor(state),
//     textColor: AppColors.lightWhite,
//     fontSize: 17.0,
//   );
// }

enum ToastStates { SUCCESS, WARNING, ERROR, NOTIFY }

/* --------- Choose Toast Color -------- */
Color chooseToastColor(ToastStates state) {
  late Color color;
  switch (state) {
    case ToastStates.SUCCESS:
      color = AppColors.green;
      break;
    case ToastStates.WARNING:
      color = AppColors.amber;
      break;
    case ToastStates.ERROR:
      color = AppColors.dRed;
      break;
    case ToastStates.NOTIFY:
      color = AppColors.grey300!;
      break;
  }
  return color;
}

// Format date method //
String formatDate(String date) {
  if (date.isDateTime && date.isNotEmpty) {
    DateTime dateWithTime = DateTime.parse(date);
    var dateFormat = intl.DateFormat.yMMMd();

    var dateString = dateFormat.add_jm().format(dateWithTime);
    return dateString;
  }
  return date;
}

//-- Capitalize --//
String capitalize(String value) {
  String cValue = StringUtils.capitalize(value);
  return cValue;
}

//--  get path --//
// Use this //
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
        await Directory(directory.path).create(recursive: true);
      }
    }
    // ignore: empty_catches
  } catch (err) {}
  return directory?.path;
}

//-- check internet method --//
Future<bool> checkInternetC() async {
  bool connection = await InternetConnectionChecker().hasConnection;
  return connection;
}

//-- knowledge type mapping --//
String mapping(String type) {
  String result = '';
  switch (type) {
    case 'how-to':
      result = 'How To';
      break;
    case 'problem-and-resolution':
      result = 'Problem & Resolution';
      break;
    case 'known-error':
      result = 'Known Error';
      break;
    default:
      result = '';
      break;
  }
  return result;
}

//-- Cancel download --//
cancelDownloadF(
    {required CancelToken cancelToken, required bool isDownloading}) {
  cancelToken.cancel();
  isDownloading = false;
}

//-- Check if file exists method --//
Future<bool> checkFileExist({required String fileName}) async {
  var storePath = await getPath();
  var filePath = '$storePath/$fileName}';
  bool fileExistCheck = await File(filePath).exists();
  return fileExistCheck;
}

//-- Open file method --//
openFile(String filePath) {
  OpenFile.open(filePath);
}

//-- Extension Method - Email validation --//
extension EmailValidator on String {
  bool get isValidEmail {
    final emailRegex = RegExp(
        r'^(([^<>()[\]\\.,;:\s@\"]+(\.[^<>()[\]\\.,;:\s@\"]+)*)|(\".+\"))@((\[[0-9]{1,3}\.[0-9]{1,3}\.[0-9]{1,3}\.[0-9]{1,3}\])|(([a-zA-Z\-0-9]+\.)+[a-zA-Z]{2,}))$');
    return emailRegex.hasMatch(this);
  }
}

//-- File Attachment image method --//
String fileAttachmentImage({required String extension}) {
  String image = '';
  extension == 'png' ||
          extension == 'jpeg' ||
          extension == 'jpg' ||
          extension == 'JPG' ||
          extension == 'svg'
      ? image = Assets.imagesPhotoIcon
      : image = Assets.imagesFileIcon;
  return image;
}
