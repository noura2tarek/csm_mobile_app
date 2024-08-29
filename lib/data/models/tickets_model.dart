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
  String? productCategory;
  String? operationalCategory;
  String? resolutionCategory;
  String? assignedGroup;
  String? assignedGroupId;
  String? assigneeUserId;
  String? assignee;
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
  String? affectedService;
  String? description;
  String? statusReason;
  String? responseSlaStage;
  String? resolutionSlaStage;
  String? additionalData;
  String? slaStatus;
  String? createdFrom;
  String? category;
  String? digitalCategoryId;
  String? subCategoryOne;
  String? subCategoryTwo;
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
    productCategory = json['productCategory'];
    operationalCategory = json['operationalCategory'];
    resolutionCategory = json['resolutionCategory'];
    assignedGroup = json['assignedGroup'];
    assignedGroupId = json['assignedGroupId'];
    assignee = json['assignee'];
    assigneeUserId = json['assigneeUserId'];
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
    affectedService = json['affectedService'];
    description = json['description'];
    statusReason = json['statusReason'];
    responseSlaStage = json['responseSlaStage'];
    additionalData = json['additionalData'];
    slaStatus = json['slaStatus'];
    createdFrom = json['createdFrom'];
    category = json['category'];
    digitalCategoryId = json['digitalCategoryId'];
    subCategoryOne = json['subCategoryOne'];
    subCategoryTwo = json['subCategoryTwo'];
    resolutionSlaStage = json['resolutionSlaStage'];
    digitalCatalogItem = json['digital_catalog_item'];
  }
}
