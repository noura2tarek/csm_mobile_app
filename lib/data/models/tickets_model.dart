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
  String? ticketType;
  String? openedDate;
  String? userEmail;
  String? description;
  String? statusReason;
  String? createdFrom;
  String? category;
  String? digitalCatalogItem;

  TicketData(
      {this.guiId,
      this.summary,
      this.status,
      this.ticketType,
      this.openedDate,
      this.description,
      this.createdFrom,
      this.digitalCatalogItem});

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
    ticketType = json['incidentType'];
    openedDate = json['openedDate'];
    userEmail = json['userEmail'];
    description = json['description'];
    statusReason = json['statusReason'];
    createdFrom = json['createdFrom'];
    category = json['category'];
    digitalCatalogItem = json['digital_catalog_item'];
  }
}
