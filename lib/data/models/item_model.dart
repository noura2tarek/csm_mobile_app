// catalogItem/all
// -- Items of sub category model --//
class ItemModel {
  String? status;
  int? length;
  String? message;
  List<ItemData>? data;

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
}

class ItemData {
  late String id;
  String? itemName;
  String? catalogItemName;
  String? itemType;
  String? itemIcon;
  int? price;
  String? priceUnit;
  String? urgency;
  String? status;
  String? description;
  late String companyId;
  ItemData(
      {required this.id,
      this.catalogItemName,
      this.itemIcon,
      this.price,
      this.priceUnit,
      this.description});

  ItemData.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    itemName = json['itemName'];
    catalogItemName = json['catalogItemName'];
    itemType = json['itemType'];
    itemIcon = json['itemIcon'];
    price = json['price'];
    priceUnit = json['priceUnit'];
    urgency = json['urgency'];
    status = json['status'];
    description = json['description'];
    companyId = json['companyId'];
  }
}
