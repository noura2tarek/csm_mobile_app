class ApiConstants {
    static const String myIp = "10.0.2.2";
    static const String baseUrl ='http://localhost:5000/api/v1';
    static const String baseUrl2 ='http://13.60.49.26:5000'; //aws
    static const String loginPath = '$baseUrl/auth/login';
    //static const String forgetPasswordApi = '$baseUrl/user/forget-password';
    // categories
    static const String getDigitalCategories = '$baseUrl/digital-catalog/{cn}/company';
    static const String getDigitalSubCategories = '$baseUrl/digitalSubcategory/{digitalCategoryId}/digital-category';
    static  String getItemsOfSubCategories({required String id}) => '$baseUrl/catalogItem/all/$id/digitalSubCategory';
    static const String getItemQuestions = '$baseUrl/catalogItem/questions';
    static const String getCustomerInfoPath = "$baseUrl/user/me";

   


}
