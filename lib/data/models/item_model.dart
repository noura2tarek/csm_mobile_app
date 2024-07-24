class ItemModel {
  String? status;
  int? length;
  String? message;
  List<ItemData>? data;

  ItemModel({this.status, this.length, this.message, this.data});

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
    final Map<String, dynamic> data =  <String, dynamic>{};
    data['status'] = status;
    data['length'] = length;
    data['message'] = message;
    if (this.data != null) {
      data['data'] = this.data!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class ItemData {
  String? id;
  String? catalogItemName;

  ItemData({this.id, this.catalogItemName});

  ItemData.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    catalogItemName = json['catalogItemName'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['id'] = id;
    data['catalogItemName'] = catalogItemName;
    return data;
  }
}
//using getItemsOfSubCategory API
//1- items case request
//{
//   "status": "success",
//   "length": 2,
//   "message": "Items with digital sub category name",
//   "data": [
//     {
//       "id": "17835f46-8e3e-4ce8-bb9e-dd0c2e11a411",
//       "catalogItemName": "Item One"
//     },
//     {
//       "id": "2aca9e3b-ed1d-4729-bf6e-2ac6b964fde9",
//       "catalogItemName": "Item Two"
//     }
//   ]
// }
//2- items case incident