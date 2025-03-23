class ContractModel {
  String? status;
  int? length;
  String? message;
  List<ContractData>? data;

  ContractModel({this.status, this.length, this.message, this.data});

  ContractModel.fromJson(Map<String, dynamic> json) {
    status = json['status'];
    length = json['length'];
    message = json['message'];
    if (json['data'] != null) {
      data = <ContractData>[];
      json['data'].forEach((v) {
        data!.add(ContractData.fromJson(v));
      });
    }
  }
}

class ContractData {
  String? guiId;
  String? contractId;
  String? companyId;
  String? period;
  String? status;
  String? startDate;
  String? expirationDate;
  String? userName;
  String? assetName;
  String? assetType;

  ContractData({
    this.guiId,
    this.contractId,
    this.companyId,
    this.period,
    this.status,
    this.startDate,
    this.expirationDate,
    this.userName,
    this.assetName,
    this.assetType,
  });

  ContractData.fromJson(Map<String, dynamic> json) {
    guiId = json['guiId'];
    contractId = json['contract_id'];
    companyId = json['companyId'];
    period = json['period'];
    status = json['status'];
    startDate = json['start_date'];
    expirationDate = json['expiration_date'];
    userName = json['userName'];
    assetName = json['assetName'];
    assetType = json['assetType'];
  }
}
