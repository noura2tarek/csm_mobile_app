/*---  Response from Get notes API-------*/
class NotesModel {
  String? status;
  int? length;
  String? message;
  List<NoteData>? data;

  NotesModel.fromJson(Map<String, dynamic> json) {
    status = json['status'];
    length = json['length'];
    message = json['message'];
    if (json['data'] != null) {
      data = <NoteData>[];
      json['data'].forEach((v) {
        data!.add(NoteData.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['status'] = status;
    data['length'] = length;
    data['message'] = message;
    if (this.data != null) {
      data['data'] = this.data!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class NoteData {
  String? requestId;
  String? noteTxt;
  String? noteAttachement;  // string
  String? authorName;
  String? authorImage;
  String? createdAt;


  NoteData.fromJson(Map<String, dynamic> json) {
    requestId = json['requestId'];
    noteTxt = json['noteTxt'];
    noteAttachement = json['noteAttachement'];
    authorName = json['authorName'];
    authorImage = json['authorImage'];
    createdAt = json['createdAt'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['requestId'] = this.requestId;
    data['noteTxt'] = this.noteTxt;
    data['noteAttachement'] = this.noteAttachement;
    data['authorName'] = this.authorName;
    data['authorImage'] = this.authorImage;
    data['createdAt'] = this.createdAt;
    return data;
  }
}
