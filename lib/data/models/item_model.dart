// catalogItem/all
// -- Items of sub category model --//
class ItemModel {
  String? status;
  int? length;
  String? message;
  List<ItemData>? data;

  ItemModel({status, length, message, data});

  ItemModel.fromJson(Map<String, dynamic> json) {
    status = json['status'];
    length = json['length'];
    message = json['message'];
    if (json['data'] != null) {
      data = <ItemData>[];
      json['data'].forEach((v) {
        data!.add(ItemData.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> mapData = new Map<String, dynamic>();
    mapData['status'] = status;
    mapData['length'] = length;
    mapData['message'] = message;
    if (data != null) {
      mapData['data'] = data!.map((v) => v.toJson()).toList();
    }
    return mapData;
  }
}

class ItemData {
  late String id;
  late String catalogItemName;
  late String itemType;
  String? itemIcon;
  int? price;
  String? priceUnit;
  String? urgency;
  String? status;
  int? expectedTime;
  String? description;
  late String companyId;
  String? catalogCategory;
  String? catalogSubCategory;
  String? createdBy;
  String? lastModifiedBy;
  int? isActive;
  int? isDeleted;
  String? createdAt;
  String? updatedAt;

  ItemData(
      {required id,
        required catalogItemName,
        required itemType,
        required itemIcon,
        required price,
        priceUnit,
        urgency,
        status,
        expectedTime,
        description,
        required companyId,
        catalogCategory,
        catalogSubCategory,
        createdBy,
        lastModifiedBy,
        isActive,
        isDeleted,
        createdAt,
        updatedAt});

  ItemData.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    catalogItemName = json['catalogItemName'];
    itemType = json['itemType'];
    itemIcon = json['itemIcon'];
    price = json['price'];
    priceUnit = json['priceUnit'];
    urgency = json['urgency'];
    status = json['status'];
    expectedTime = json['expectedTime'];
    description = json['description'];
    companyId = json['companyId'];
    catalogCategory = json['catalogCategory'];
    catalogSubCategory = json['catalogSubCategory'];
    createdBy = json['created_by'];
    lastModifiedBy = json['last_modified_by'];
    isActive = json['is_active'];
    isDeleted = json['is_deleted'];
    createdAt = json['created_at'];
    updatedAt = json['updated_at'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data =  <String, dynamic>{};
    data['id'] = id;
    data['catalogItemName'] = catalogItemName;
    data['itemType'] = itemType;
    data['itemIcon'] = itemIcon;
    data['price'] = price;
    data['priceUnit'] = priceUnit;
    data['urgency'] = urgency;
    data['status'] = status;
    data['expectedTime'] = expectedTime;
    data['description'] = description;
    data['companyId'] = companyId;
    data['catalogCategory'] = catalogCategory;
    data['catalogSubCategory'] = catalogSubCategory;
    data['created_by'] = createdBy;
    data['last_modified_by'] = lastModifiedBy;
    data['is_active'] = isActive;
    data['is_deleted'] = isDeleted;
    data['created_at'] = createdAt;
    data['updated_at'] = updatedAt;
    return data;
  }
}
