class AnnouncementAndOutModel {
  String? status;
  int? length;
  String? message;
  List<AnnouncementAndOutData>? data;

  AnnouncementAndOutModel({this.status, this.length, this.message, this.data});

  AnnouncementAndOutModel.fromJson(Map<String, dynamic> json) {
    status = json['status'];
    length = json['length'];
    message = json['message'];
    if (json['data'] != null) {
      data = <AnnouncementAndOutData>[];
      json['data'].forEach((v) {
        data!.add(AnnouncementAndOutData.fromJson(v));
      });
    }
  }
}

class AnnouncementAndOutData {
  String? id;
  String? guiId;
  String? summary;
  String? description;
  String? serviceName;
  String? createdAt;
  String? createdFrom;

  AnnouncementAndOutData({
    this.id,
    this.guiId,
    this.summary,
    this.description,
    this.serviceName,
    this.createdAt,
    this.createdFrom,
  });

  AnnouncementAndOutData.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    guiId = json['gui_id'];
    summary = json['summary'];
    description = json['description'];
    serviceName = json['serviceName'];
    createdAt = json['created_at'];
    createdFrom = json['createdFrom'];
  }
}
