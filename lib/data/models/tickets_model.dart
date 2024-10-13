class TicketsModel {
  String? status;
  int? length;
  String? message;
  List<TicketData>? data;

  TicketsModel.fromJson(Map<String, dynamic> json) {
    status = json['status'];
    length = json['length'];
    message = json['message'];
    if (json['data'] != null) {
      data = <TicketData>[];
      json['data'].forEach((v) {
        data!.add(TicketData.fromJson(v));
      });
    }
  }
}

class TicketData {
  String? id;
  int? reqNumber;
  String? guiId;
  String? priority;
  String? summary;
  String? customerId;
  String? status;
  String? customer;
  String? assignedGroup;
  String? assignee;
  String? urgency;
  String? impact;
  String? ticketType;
  String? openedDate;
  String? expectedResolution;
  String? userEmail;
  String? companyName;
  String? description;
  String? statusReason;
  String? createdFrom;
  String? category;
  String? digitalCategoryId;
  String? digitalCatalogItem;

  TicketData.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    reqNumber = json['reqNumber'];
    guiId = json['guiId'];
    priority = json['periority'];
    summary = json['summary'];
    customerId = json['customerId'];
    status = json['status'];
    customer = json['customer'];
    assignedGroup = json['assignedGroup'];
    assignee = json['assignee'];
    urgency = json['urgency'];
    impact = json['impact'];
    ticketType = json['incidentType'];
    openedDate = json['openedDate'];
    expectedResolution = json['expectedResolution'];
    userEmail = json['userEmail'];
    companyName = json['companyName'];
    description = json['description'];
    statusReason = json['statusReason'];
    createdFrom = json['createdFrom'];
    category = json['category'];
    digitalCategoryId = json['digitalCategoryId'];
    digitalCatalogItem = json['digital_catalog_item'];
  }
}
