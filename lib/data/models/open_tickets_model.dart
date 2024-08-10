class OpenTicketsModel {
  String? status;
  int? length;
  String? message;
  List<TicketData>? data;

  OpenTicketsModel.fromJson(Map<String, dynamic> json) {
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
  String? periority;
  String? summary;
  String? status;
  String? customer;
  String? category;
  String? assignedGroupId;
  String? assignedGroup;
  String? assigneeUserId;
  String? assignee;
  String? urgency;
  String? impact;
  String? incidentType;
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
  String? slaStatus;
  dynamic additionalData;

  TicketData.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    reqNumber = json['reqNumber'];
    guiId = json['guiId'];
    periority = json['periority'];
    summary = json['summary'];
    status = json['status'];
    customer = json['customer'];
    category = json['category'];
    assignedGroupId = json['assignedGroupId'];
    assignedGroup = json['assignedGroup'];
    assigneeUserId = json['assigneeUserId'];
    assignee = json['assignee'];
    urgency = json['urgency'];
    impact = json['impact'];
    incidentType = json['incidentType'];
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
    slaStatus = json['slaStatus'];
    additionalData = json['additionalData'];
  }
}
