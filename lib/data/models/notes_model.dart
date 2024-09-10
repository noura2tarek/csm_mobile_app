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
}

class NoteData {
  String? requestId;
  String? noteTxt;
  String? noteAttachement; // string //foramted date - file name + extension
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
}
