import 'package:csm_app/data/models/announcement_and_out_model.dart';

class AnnouncementAndOutDetailsModel {
  String? status;
  String? message;
  AnnouncementAndOutData? data;

  AnnouncementAndOutDetailsModel({this.status, this.message, this.data});

  AnnouncementAndOutDetailsModel.fromJson(Map<String, dynamic> json) {
    status = json['status'];
    message = json['message'];
    data =
        json['data'] != null ? AnnouncementAndOutData.fromJson(json['data']) : null;
  }
}
