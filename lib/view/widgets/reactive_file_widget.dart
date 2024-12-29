import 'package:dio/dio.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:permission_handler/permission_handler.dart';
import '../../../core/utils/app_colors.dart';
import '../../../core/utils/app_images.dart';
import '../../core/functions/functions.dart';
import '../../data/data_source/remote/dio_helper.dart';
import '../../data/data_source/static/values/values.dart';

class ReactiveFileWidget extends StatefulWidget {
  const ReactiveFileWidget({
    super.key,
    required this.fileName,
    this.fileSize,
    this.fileImage = Assets.imagesFileIcon,
    this.startPadding = 18.0,
    required this.url,
  });

  final String fileName;
  final String? fileSize;
  final String fileImage;
  final double startPadding;
  final String url;

  @override
  State<ReactiveFileWidget> createState() => _ReactiveFileWidgetState();
}

class _ReactiveFileWidgetState extends State<ReactiveFileWidget> {
  late bool isDownloading;
  late bool fileExists;
  double progress = 0;
  late String filePath;
  late CancelToken _cancelToken;

  //-- Download method -- //
  _downloadF({
    required String url,
    required String path,
  }) async {
    isDownloading = true;
    progress = 0;
    setState(() {
      isDownloading = true;
      progress = 0;
    });
    try {
      await DioHelper.downloadFile(
        url: url,
        token: pToken,
        savePath: path,
        onReceiveProgress: (count, total) {
          setState(() {
            progress = (count / total);
          });
        },
        cancelToken: _cancelToken,
      );
      setState(() {
        isDownloading = false;
        fileExists = true;
      });
    } catch (e) {
      setState(() {
        isDownloading = false;
      });
    }
  }

  //-- start Download method --//
  _startDownload({required String url}) async {
    _cancelToken = CancelToken();
    var storePath = await getPath();
    filePath = '$storePath/${widget.fileName}';
    if (await Permission.storage.request().isGranted) {
      _downloadF(url: url, path: filePath);
    } else {
      var status = await Permission.manageExternalStorage.request();
      if (status.isDenied) {
        openAppSettings();
      } else if (status.isPermanentlyDenied) {
        openAppSettings();
      } else {
        _downloadF(url: url, path: filePath);
      }
    }
  }

  //-- Cancel download --//
  _cancelDownload() {
    cancelDownloadF(cancelToken: _cancelToken, isDownloading: isDownloading);
    setState(() {});
  }

  //-- Check if file exists method --//
  _checkFileExistF() async {
    bool isExist = await checkFileExist(fileName: widget.fileName);
    setState(() {
      fileExists = isExist;
    });
  }

  @override
  void initState() {
    super.initState();
    _cancelToken = CancelToken();
    isDownloading = false;
    fileExists = false;
    _checkFileExistF();
  }

  @override
  Widget build(BuildContext context) {
    return ListTile(
      onTap: () {
        if (fileExists) {
          openFile(filePath);
        }
      },
      contentPadding:
          EdgeInsetsDirectional.only(start: widget.startPadding, end: 10.0),
      title: Text(
        widget.fileName.substring(15),
        style: Theme.of(context).textTheme.bodySmall?.copyWith(fontSize: 13),
      ),
      subtitle: widget.fileSize != null
          ? Text(
              widget.fileSize!,
              style: Theme.of(context)
                  .textTheme
                  .bodySmall!
                  .copyWith(color: AppColors.black45),
            )
          : null,
      leading: SvgPicture.asset(
        widget.fileImage,
        height: 35.0,
        width: 35.0,
        fit: BoxFit.cover,
      ),
      trailing: Visibility(
        visible: !fileExists,
        child: IconButton(
          onPressed: () {
            _startDownload(url: widget.url);
          },
          icon: isDownloading
              ? Stack(
                  alignment: Alignment.center,
                  children: [
                    CircularProgressIndicator(
                      value: progress,
                      strokeWidth: 2.4,
                      backgroundColor: Colors.grey,
                      valueColor: const AlwaysStoppedAnimation<Color>(
                          AppColors.primaryColor,
                      ),
                    ),
                    IconButton(
                        icon: const Icon(
                          CupertinoIcons.clear,
                          size: 16.0,
                        ),
                        onPressed: () {
                          _cancelDownload();
                        })
                  ],
                )
              : const Icon(
                  Icons.download_outlined,
                  color: AppColors.grey3,
                ),
        ),
      ),
    );
  }
}
