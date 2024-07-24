import 'dart:html';

class NoteModel {
  late String userId;
  late String requestId;
  late String noteTitle;
  File? attachmentFile;  // type of file?
  String? noteTime;

  // make this model to json when send to API

  NoteModel(
      {required this.userId,
      required this.requestId,
      required this.noteTitle,
      required this.attachmentFile,
      });

  NoteModel.fromJson(Map<String, dynamic> json) {
    userId = json['authorId'];
    requestId = json['requestId'];
    noteTitle = json['noteTitle'];
    noteTime = json['noteTime'];
    attachmentFile = json['noteAttachment'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = Map<String, dynamic>();
    data['authorId'] = userId;
    data['requestId'] = requestId;
    data['noteTitle'] = noteTitle;
    data['noteAttachment'] = attachmentFile;
    return data;
  }
}
