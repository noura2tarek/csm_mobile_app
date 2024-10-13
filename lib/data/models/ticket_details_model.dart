class TicketDetailsModel {
  String? status;
  int? length;
  String? message;
  List<TicketDetailsData>? data;

  TicketDetailsModel.fromJson(Map<String, dynamic> json) {
    status = json['status'];
    length = json['length'];
    message = json['message'];
    if (json['data'] != null) {
      data = <TicketDetailsData>[];
      json['data'].forEach((v) {
        data!.add(TicketDetailsData.fromJson(v));
      });
    }
  }
}

class TicketDetailsData {
  String? id;
  int? reqNumber;
  String? guiId;
  String? priority;
  String? summary;
  String? status;
  String? customer;
  String? category;
  String? assignedGroup;
  String? assignee;
  String? assigneeEmail;
  String? assigneeMobileNumber;
  String? urgency;
  String? impact;
  String? ticketType;
  String? openedDate;
  String? expectedResolution;
  String? userMobileNumber;
  String? userEmail;
  String? companyName;
  String? description;
  String? statusReason;
  String? digitalItemId;
  String? digitalItemName;

  TicketDetailsData.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    reqNumber = json['reqNumber'];
    guiId = json['guiId'];
    priority = json['periority'];
    summary = json['summary'];
    status = json['status'];
    customer = json['customer'];
    category = json['category'];
    assignedGroup = json['assignedGroup'];
    assignee = json['assignee'];
    assigneeEmail = json['assigneeEmail'];
    assigneeMobileNumber = json['assigneeMobileNumber'];
    urgency = json['urgency'];
    impact = json['impact'];
    ticketType = json['incidentType'];
    openedDate = json['openedDate'];
    expectedResolution = json['expectedResolution'];
    userMobileNumber = json['userMobileNumber'];
    userEmail = json['userEmail'];
    companyName = json['companyName'];
    description = json['description'];
    statusReason = json['statusReason'];
    digitalItemId = json['digitalItemId'];
    digitalItemName = json['digitalItemName'];
  }
}
