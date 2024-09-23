import 'dart:io';
import 'package:csm_app/controllers/open_tickets/ticket_details_controller.dart';
import 'package:dio/dio.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:open_file/open_file.dart';
import 'package:permission_handler/permission_handler.dart';
import '../../../core/utils/app_colors.dart';
import '../../../core/utils/app_images.dart';
import '../../core/functions/functions.dart';
import '../../core/values/values.dart';
import '../../data/data_source/remote/api_constants.dart';
import '../../data/data_source/remote/dio_helper.dart';

class ReactiveFileRow extends StatefulWidget {
  const ReactiveFileRow({
    super.key,
    required this.fileName,
    this.fileSize,
    this.fileImage = Assets.imagesFileIcon,
    this.startPadding = 18.0,
  });

  final String fileName;
  final String? fileSize;
  final String fileImage;
  final double startPadding;

  @override
  State<ReactiveFileRow> createState() => _ReactiveFileRowState();
}

class _ReactiveFileRowState extends State<ReactiveFileRow> {
  late bool downloading;
  late bool fileExists;
  double progress = 0;
  late String filePath;
  late CancelToken cancelToken;

  //-- Download file method --//
  startDownload({required String ticketType, required String id}) async {
    cancelToken = CancelToken();
    var storePath = await getPath();
    filePath = '$storePath/${widget.fileName}';
    setState(() {
      downloading = true;
      progress = 0;
    });
    if (await Permission.storage.request().isGranted) {
      try {
        await DioHelper.downloadFile(
            url: ticketType == "request"
                ? ApiConstants.downloadRequestNotePath(
                    requestId: id, noteAttachment: widget.fileName)
                : ApiConstants.downloadIncidentNotePath(
                    incidentId: id, noteAttachment: widget.fileName),
            token: pToken,
            savePath: filePath,
            onReceiveProgress: (count, total) {
              setState(() {
                progress = (count / total);
              });
            },
            cancelToken: cancelToken);
        setState(() {
          downloading = false;
          fileExists = true;
        });
      } catch (e) {
        setState(() {
          downloading = false;
        });
      }
    } else {
      setState(() {
        downloading = false;
      });
      await Permission.storage.request();
      if (await Permission.storage.request().isGranted) {
        try {
          setState(() {
            downloading = true;
            progress = 0;
          });
          await DioHelper.downloadFile(
              url: ticketType == "request"
                  ? ApiConstants.downloadRequestNotePath(
                      requestId: id, noteAttachment: widget.fileName)
                  : ApiConstants.downloadIncidentNotePath(
                      incidentId: id, noteAttachment: widget.fileName),
              token: pToken,
              savePath: filePath,
              onReceiveProgress: (count, total) {
                setState(() {
                  progress = (count / total);
                });
              },
              cancelToken: cancelToken);
          setState(() {
            downloading = false;
            fileExists = true;
          });
        } catch (e) {
          setState(() {
            downloading = false;
          });
        }
      }
    }
  }

  //-- Cancel download --//
  cancelDownload() {
    cancelToken.cancel();
    setState(() {
      downloading = false;
    });
  }

  //-- Check if file exists method --//
  checkFileExist() async {
    var storePath = await getPath();
    filePath = '$storePath/${widget.fileName}';
    bool fileExistCheck = await File(filePath).exists();
    setState(() {
      fileExists = fileExistCheck;
    });
  }

  //-- Open file method --//
  openFile() {
    OpenFile.open(filePath);
  }

  @override
  void initState() {
    super.initState();
    downloading = false;
    fileExists = false;
    checkFileExist();
  }

  @override
  Widget build(BuildContext context) {
    return GetBuilder<TicketDetailsControllerImp>(
      builder: (controller) {
        return ListTile(
          onTap: () {
            if (fileExists) {
              openFile();
            }
          },
          contentPadding:
              EdgeInsetsDirectional.only(start: widget.startPadding, end: 10.0),
          title: Text(
            widget.fileName.substring(15),
            style:
                Theme.of(context).textTheme.bodySmall?.copyWith(fontSize: 13),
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
          leading: Image.asset(
            widget.fileImage,
            height: 35.0,
            width: 35.0,
            fit: BoxFit.cover,
          ),
          trailing: Visibility(
            visible: !fileExists,
            child: IconButton(
              onPressed: () {
                startDownload(
                    ticketType: controller.ticketType, id: controller.id);
              },
              icon: downloading
                  ? Stack(
                      alignment: Alignment.center,
                      children: [
                        CircularProgressIndicator(
                          value: progress,
                          strokeWidth: 2.4,
                          backgroundColor: Colors.grey,
                          valueColor: const AlwaysStoppedAnimation<Color>(
                              AppColors.primaryColor),
                        ),
                        IconButton(
                          icon: const Icon(
                            CupertinoIcons.clear,
                            size: 16.0,
                          ),
                          onPressed: cancelDownload,
                        )
                      ],
                    )
                  : const Icon(
                      Icons.download_outlined,
                      color: AppColors.grey3,
                    ),
            ),
          ),
        );
      },
    );
  }
}
