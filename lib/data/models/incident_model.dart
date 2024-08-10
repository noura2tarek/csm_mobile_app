class IncidentModel {
  String? status;
  int? length;
  String? message;
  List<Data>? data;

  IncidentModel.fromJson(Map<String, dynamic> json) {
    status = json['status'];
    length = json['length'];
    message = json['message'];
    if (json['data'] != null) {
      data = <Data>[];
      json['data'].forEach((v) {
        data!.add( Data.fromJson(v));
      });
    }
  }
}

class Data {
  String? id;
  String? guiId;
  String? responseSlaStage;
  String? responseExecutedTime;
  String? responseRemainingTime;
  String? companyId;
  String? agentId;
  String? customerId;
  String? assigneeUserId;
  String? productCategoryId;
  String? resolutionCategoryId;
  String? operationalCategoryId;
  String? digitalCategoryId;
  String? digitalCatalogItemId;
  String? supportGroupId;
  String? summary;
  String? description;
  String? incidentType;
  String? periority;
  String? impact;
  String? urgency;
  String? anotherContact;
  String? serviceId;
  String? slaResponseId;
  String? status;
  String? statusReason;
  String? openedDate;
  String? expectedResolution;
  String? createdBy;
  String? lastModifiedBy;
  int? isActive;
  int? isDeleted;
  String? createdAt;
  String? updatedAt;

  Data.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    guiId = json['guiId'];
    responseSlaStage = json['responseSlaStage'];
    responseExecutedTime = json['responseExecutedTime'];
    responseRemainingTime = json['responseRemainingTime'];
    companyId = json['companyId'];
    agentId = json['agentId'];
    customerId = json['customerId'];
    assigneeUserId = json['assigneeUserId'];
    productCategoryId = json['product_categoryId'];
    resolutionCategoryId = json['resolution_categoryId'];
    operationalCategoryId = json['operational_categoryId'];
    digitalCategoryId = json['digitalCategoryId'];
    digitalCatalogItemId = json['digitalCatalogItemId'];
    supportGroupId = json['supportGroupId'];
    summary = json['summary'];
    description = json['description'];
    incidentType = json['incidentType'];
    periority = json['periority'];
    impact = json['impact'];
    urgency = json['urgency'];
    anotherContact = json['anotherContact'];
    serviceId = json['serviceId'];
    slaResponseId = json['slaResponseId'];
    status = json['status'];
    statusReason = json['statusReason'];
    openedDate = json['openedDate'];
    expectedResolution = json['expectedResolution'];
    createdBy = json['created_by'];
    lastModifiedBy = json['last_modified_by'];
    isActive = json['is_active'];
    isDeleted = json['is_deleted'];
    createdAt = json['created_at'];
    updatedAt = json['updated_at'];
  }
}
