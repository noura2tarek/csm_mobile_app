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
  String? assignedGroupId;
  String? assignedGroup;
  String? assigneeUserId;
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
  String? userContactType;
  String? companyName;
  String? department;
  String? organization;
  String? subCategoryOne;
  String? subCategoryTwo;
  String? affectedService;
  String? description;
  String? statusReason;
  String? resolutionSlaStage;
  String? responseSlaStage;
  String? digitalItemId;
  String? digitalItemName;

  TicketDetailsData(
      {this.id,
      this.reqNumber,
      this.guiId,
      this.priority,
      this.summary,
      this.status,
      this.customer,
      this.category,
      this.assignedGroupId,
      this.assignedGroup,
      this.assigneeUserId,
      this.assignee,
      this.assigneeEmail,
      this.assigneeMobileNumber,
      this.urgency,
      this.impact,
      this.ticketType,
      this.openedDate,
      this.expectedResolution,
      this.userMobileNumber,
      this.userEmail,
      this.userContactType,
      this.companyName,
      this.department,
      this.organization,
      this.subCategoryOne,
      this.subCategoryTwo,
      this.affectedService,
      this.description,
      this.statusReason,
      this.resolutionSlaStage,
      this.responseSlaStage,
      this.digitalItemName,
      this.digitalItemId});

  TicketDetailsData.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    reqNumber = json['reqNumber'];
    guiId = json['guiId'];
    priority = json['periority'];
    summary = json['summary'];
    status = json['status'];
    customer = json['customer'];
    category = json['category'];
    assignedGroupId = json['assignedGroupId'];
    assignedGroup = json['assignedGroup'];
    assigneeUserId = json['assigneeUserId'];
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
    userContactType = json['userContactType'];
    companyName = json['companyName'];
    department = json['department'];
    organization = json['organization'];
    subCategoryOne = json['subCategoryOne'];
    subCategoryTwo = json['subCategoryTwo'];
    affectedService = json['affectedService'];
    description = json['description'];
    statusReason = json['statusReason'];
    resolutionSlaStage = json['resolutionSlaStage'];
    responseSlaStage = json['responseSlaStage'];
    digitalItemId = json['digitalItemId'];
    digitalItemName = json['digitalItemName'];
  }
}
