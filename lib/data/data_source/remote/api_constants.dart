class ApiConstants {
  //127.0.0.1
  //static const String baseUrl = 'http://16.16.184.181:5000/api/v1';

  // static const String baseUrl2 = 'http://10.0.2.2:5000/api/v1'; // virtual device
  static const String baseUrl = 'http://localhost:5000/api/v1'; // remote database in post man and web

  // Auth
  static const String loginPath = '$baseUrl/auth/login';
  static const String getCustomerInfoPath = "$baseUrl/user/me";

  //static const String forgetPasswordApi = '$baseUrl/user/forget-password';
  // categories
  static String getDigitalCategories({required String id}) =>
      '${ApiConstants.baseUrl}/digital-catalog/$id/company-id';

  // Items or issues of sub category
  static String getItemsOfSubCategories({required String id}) =>
      '$baseUrl/catalogItem/all/$id/digitalSubCategory';

  // Item questions
  static String getItemQuestions({required String id}) =>
      '$baseUrl/catalogItem/$id/questions';

  // Add request / create request path
  static const String addRequestPath = "$baseUrl/request/customer-request";

  // Add incident
  static const String addIncidentPath =
      "$baseUrl/incident/createCustomerIncident";

  // My open tickets
  static const String myOpenTicketsPath = "$baseUrl/ticket/my-open-tickets";

  // Get request details
  // need guiId in path & authorization
  static String getRequestDetailsPath({required String id}) => "$baseUrl/request/$id";
  static String getIncidentDetailsPath({required String id}) => "$baseUrl/incident/$id";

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

  // add incident note
  // need token and body  post
  //Add Request Note Body :
  // requestId, authorId, noteTxt
  // + note Attachment (file)
  static const String addIncidentNotePath = "$baseUrl/incident/addIncidentNote";

  // get request notes
  // need requestId in path & token in authorization
  static String getIncidentNotesPath({required String id}) =>
      "$baseUrl/incident/incidentNotes/$id";

}
