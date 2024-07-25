class ApiConstants {
    static const String myIp = "10.0.2.2";
    //127.0.0.1
    static const String baseUrl ='http://16.16.184.181:5000/api/v1';
    static const String baseUrl2 ='http://10.0.2.2:5000/api/v1';  // virtual device
    //auth
    static const String loginPath = '$baseUrl/auth/login';
    static const String getCustomerInfoPath = "$baseUrl/user/me";

    //static const String forgetPasswordApi = '$baseUrl/user/forget-password';
    // categories
    static  String getDigitalCategories({required String id}) => '${ApiConstants.baseUrl}/digital-catalog/$id/company-id';
    static  String getItemsOfSubCategories({required String id}) => '$baseUrl/catalogItem/all/$id/digitalSubCategory';
    // item questions
    static const String getItemQuestions = '$baseUrl/catalogItem/questions';
    // add request / create request path
    static const String addRequestPath = "$baseUrl/request/addRequest";
    // get ticket details

    // add request note

    // get request notes

   


}
