class AssetModel {
  String? status;
  int? length;
  String? message;
  List<AssetData>? data;

  AssetModel({this.status, this.length, this.message, this.data});

  AssetModel.fromJson(Map<String, dynamic> json) {
    status = json['status'];
    length = json['length'];
    message = json['message'];
    if (json['data'] != null) {
      data = <AssetData>[];
      json['data'].forEach((v) {
        data!.add(AssetData.fromJson(v));
      });
    }
  }
}

class AssetData {
  String? id;
  String? guiId;
  String? assetType;
  String? assetName;
  String? imageUrl;
  String? serialNumber;
  String? ownerName;
  String? companyName;
  String? serviceName;
  String? supported;

  AssetData({
    this.id,
    this.guiId,
    this.assetType,
    this.assetName,
    this.serialNumber,
    this.ownerName,
    this.companyName,
    this.serviceName,
    this.imageUrl,
    this.supported,
  });

  AssetData.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    guiId = json['guiId'];
    assetType = json['asset_type'];
    assetName = json['asset_name'];
    serialNumber = json['serial_number'];
    ownerName = json['ownerName'];
    companyName = json['companyName'];
    serviceName = json['serviceName'];
    imageUrl = json['imageUrl'];
    supported = json['supported'];
  }
}
