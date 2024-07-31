class ApiConstants {
  static const String myIp = "10.0.2.2";

  //127.0.0.1
  static const String baseUrl = 'http://16.16.184.181:5000/api/v1';
  static const String baseUrl2 = 'http://10.0.2.2:5000/api/v1'; // virtual device
  static const String baseUrl3 = 'http://localhost:5000/api/v1'; // remote database in post man and web

  //auth
  static const String loginPath = '$baseUrl/auth/login';
  static const String getCustomerInfoPath = "$baseUrl/user/me";

  //static const String forgetPasswordApi = '$baseUrl/user/forget-password';
  // categories
  static String getDigitalCategories({required String id}) =>
      '${ApiConstants.baseUrl}/digital-catalog/$id/company-id';

  static String getItemsOfSubCategories({required String id}) =>
      '$baseUrl/catalogItem/all/$id/digitalSubCategory';

  // item questions
  static String getItemQuestions({required String id}) => '$baseUrl/catalogItem/$id/questions';
  // add request / create request path
  static const String addRequestPath = "$baseUrl/request/customer-request";

  // get ticket details
  // need guiId in path & authorization
  static String getRequestDetailsPath({required String id}) =>
      "$baseUrl/request/$id";

  // add request note
  // need token and body  post
  //Add Request Note Body :
  // requestId, authorId, noteTxt
  // + noteAttachement (file)
  static const String addRequestNotePath = "$baseUrl/request/addRequestNote";

  // get request notes
  // need requestId in path & token in authorization
  static String getRequestNotesPath({required String id}) =>
      "$baseUrl/request/requestNotes/$id";
}
