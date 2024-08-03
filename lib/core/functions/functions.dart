import 'dart:math';
import 'package:file_picker/file_picker.dart';

//Public methods
// Get File Size Method
String getFileSizeString({required int bytes, int decimals = 0}) {
  const suffixes = ["B", "KB", "MB", "GB", "TB"];
  var i = (log(bytes) / log(1024)).floor();
  return ((bytes / pow(1024, i)).toStringAsFixed(decimals)) + suffixes[i];
}

// pick file method
Future<PlatformFile?> pickFile() async {
  FilePickerResult? result = await FilePicker.platform.pickFiles(
    allowedExtensions: ['jpg', 'png' , 'pdf', 'doc'],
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
