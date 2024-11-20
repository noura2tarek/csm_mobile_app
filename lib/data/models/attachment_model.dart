class AttachmentModel {
  String? status;
  int? length;
  String? message;
  List<AttachmentData>? data;

  AttachmentModel({this.status, this.length, this.message, this.data});

  AttachmentModel.fromJson(Map<String, dynamic> json) {
    status = json['status'];
    length = json['length'];
    message = json['message'];
    if (json['data'] != null) {
      data = <AttachmentData>[];
      json['data'].forEach((v) {
        data!.add(AttachmentData.fromJson(v));
      });
    }
  }
}

class AttachmentData {
  String? id;
  String? announcementId;
  String? outageId;
  String? attachment;
  int? isActive;
  String? createdAt;

  AttachmentData({
    this.id,
    this.announcementId,
    this.outageId,
    this.attachment,
    this.isActive,
    this.createdAt,
  });

  AttachmentData.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    announcementId = json['annoucment_id'];
    outageId = json['outage_id'];
    attachment = json['attachment'];
    isActive = json['is_active'];
    createdAt = json['created_at'];
  }
}
