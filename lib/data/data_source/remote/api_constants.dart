class ApiConstants {
  // static const String baseUrl = 'https://api.csm.aitbeg.com/api/v1'; // production
    static const String baseUrl = 'https://test-api.csm.aitbeg.com/api/v1'; // test environment
 // static const String baseUrl = 'http://192.168.1.11:5000/api/v1'; // local

  //--  Auth APIS --//
  static const String loginPath = '$baseUrl/auth/login';
  static const String getCustomerInfoPath = "$baseUrl/user/me";

  // type: post - take email in data , verify it and send token to it.
  static const String forgetPasswordApi = '$baseUrl/auth/forgot-password';

  // Api-type: patch - reset p.
  // need password, confirm password amd email in body and reset token in path
  static String resetPasswordApi({required String code}) =>
      '$baseUrl/auth/reset-password/$code';

  //-- Digital catalog categories API --//
  // categories using company id
  static String getDigitalCategories({required String id}) =>
      '$baseUrl/digital-catalog/$id/company-id';

  // Items or issues of sub category (id)
  static String getItemsOfSubCategory({required String id}) =>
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
  static String getRequestDetailsPath({required String id}) =>
      "$baseUrl/request/$id";

  // Get item questions and answers of certain request
  // need item id in path & authorization
  static String getItemQuestionsAndAnswersPath({required String itemId}) =>
      "$baseUrl/catalogItem/$itemId/questions-answers";

  // Get incident details
  // need guiId in path & authorization
  static String getIncidentDetailsPath({required String id}) =>
      "$baseUrl/incident/$id";

  // Add request note
  static const String addRequestNotePath = "$baseUrl/request/addRequestNote";

  // Get request notes
  // need requestId in path & token in authorization
  static String getRequestNotesPath({required String id}) =>
      "$baseUrl/request/requestNotes/$id";

  // Add incident note
  static const String addIncidentNotePath = "$baseUrl/incident/addIncidentNote";

  // Get incident notes
  // need incidentId in path & token in authorization
  static String getIncidentNotesPath({required String id}) =>
      "$baseUrl/incident/incidentNotes/$id";

  // Approve request API -- patch
  // need request id and token
  static String approveRequestPath({required String id}) =>
      "$baseUrl/request/$id/approve";

  // Reject request API -- patch
  // need request id in path , "rejectReason" in body and token
  static String rejectRequestPath({required String id}) =>
      "$baseUrl/request/$id/reject";

  // Get my Approvals -- need token
  static const String getRequestApprovalsPath = "$baseUrl/request/my-approvals";

  // Escalate request
  static String escalateRequestPath({required String id}) =>
      "$baseUrl/request/$id/escalate";

  // Re Open request
  static String reopenRequestPath({required String id}) =>
      "$baseUrl/request/$id/reopen";

  // Cancel request
  static String cancelRequestPath({required String id}) =>
      "$baseUrl/request/$id/cancel";

  // Escalate Incident
  static String escalateIncidentPath({required String id}) =>
      "$baseUrl/incident/$id/escalate";

  // Re Open Incident
  static String reopenIncidentPath({required String id}) =>
      "$baseUrl/incident/$id/reopen";

  // Cancel Incident
  static String cancelIncidentPath({required String id}) =>
      "$baseUrl/incident/$id/cancel";

  // Get terms and conditions
  static const String getTermsPath = "$baseUrl/system/terms";

  // Get Policies
  static const String getPoliciesPath = "$baseUrl/system/policies";

  // Get Contact us info
  static const String getContactPath = "$baseUrl/system/contact-info";

  // Search ticket API by item name in path and token
  static String searchTicketPath({required String itemName}) =>
      "$baseUrl/ticket/$itemName/search";

  // All items in system API
  static const String allItemsPath = '$baseUrl/catalogItem/all';

  // Quick Request API
  static const String quickRequestPath = '$baseUrl/request/quick';

  // Quick Incident API
  static const String quickIncidentPath = '$baseUrl/incident/quick';

  // Download request note - Get
  static String downloadRequestNotePath(
          {required String requestId, required String noteAttachment}) =>
      "$baseUrl/request/download/$requestId/$noteAttachment";

  // Download incident note - Get
  static String downloadIncidentNotePath(
          {required String incidentId, required String noteAttachment}) =>
      "$baseUrl/incident/download/$incidentId/$noteAttachment";

  ////////-- Get all knowledge base --///////
  static const String knowledgeBasePath = '$baseUrl/knowledge/all';

  // Get Knowledge details
  // need guiId in path & authorization
  static String getKnowledgeDetailsPath({required String guiId}) =>
      "$baseUrl/knowledge/$guiId";

  // Download knowledge attachment - Get
  static String downloadKnowledgeAttachmentPath(
          {required String knowledgeId, required String attachment}) =>
      "$baseUrl/knowledge/download/$knowledgeId/$attachment";

  // Search in Knowledge using key in query parameters
  static String searchKnowledgePath() => "$baseUrl/knowledge/search";

  //------ Announcement Apis  -----//
  //4
  // Get all announcements
  static const String announcementsPath = '$baseUrl/announcement/all';

  // Get announcement details by guiId
  static String getAnnouncementDetailsPath({required String guiId}) =>
      "$baseUrl/announcement/$guiId";

  // Get announcement attachments by guiId
  static String getAnnouncementAttachmentsPath({required String guiId}) =>
      "$baseUrl/announcement/$guiId/attachments";

  // Download announcement attachment - Get
  static String downloadAnnouncementAttachmentPath(
          {required String annGuiId, required String attachment}) =>
      "$baseUrl/announcement/download/$annGuiId/$attachment";

  //------  Outage Apis  -----///
  //4
  // Get all outages
  static const String outagesPath = '$baseUrl/outage/all';

  // Get outage details by guiId
  static String getOutageDetailsPath({required String guiId}) =>
      "$baseUrl/outage/$guiId";

  // Get outage attachments by guiId
  static String getOutageAttachmentsPath({required String guiId}) =>
      "$baseUrl/outage/$guiId/attachments";

  // Download outage attachment - by guiId and attachment
  static String downloadOutageAttachmentPath(
          {required String outGuiId, required String attachment}) =>
      "$baseUrl/outage/download/$outGuiId/$attachment";

  //-------------------------//
  // Get User Assets Api
  static const String getUserAssetsPath = "$baseUrl/asset/getAssetsByUser";
  // Get User Contracts Api
  static const String getUserContractsPath = "$baseUrl/contract/getContractsByUser";

}
