//----------- edit category model

class CategoryModel {
  late dynamic status;  //string
  dynamic message;   //string
  //UserData? data;

  CategoryModel.fromJson(Map<String, dynamic> json) {
    status = json['status'];
    message = json['message'];
    //data = json['data'] != null ? UserData.fromJson(json['data']) : null;
  }
}
