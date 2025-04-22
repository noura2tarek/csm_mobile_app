# CSM - Customer Services Management Application

## General Description
Customer Services Management (CSM) solution mobile application.
The solution consists of a web application (angular and Node.js) and flutter mobile application. 
It is designed to control customer services and needs, allowing issues to be resolved effectively and quickly.
That means improving customer satisfaction. Whether your team in the company needs some requests or general customer, he can make a request or incident using the mobile app and the support team will see his request in the web console and contact him as soon as possible.

The user types include:
- Admin.  
- Support.  
- Customer (normar customer or manager).  
  
Every user in this system has a certain authorization starting from the admin to the customer.
           
This **flutter CSM app** is designed as a **Customer View** and his needs.

--------------------------------------------

# State Management
  GetX

# Architecture design
   - The files structured using **MVC** and they are:                       
      - **core folder** :includes services, localization feature, functions, utils, and error handler.                              
      - **controllers folder** : includes the app logic and controllers.                            
      - **data folder**: includes any dealing with data such as models, api constants , and local storage.                            
      - **view folder**: includes the application UI (screens and widgets).                    

  -------------------------------------------  
  
# Features
 - Control and simplify customer services.
 - Enable users to submit their ticket (request/incident) by selecting suitable categories.
 - The user can check and track his ticket's status.
 - The user can check his assets and contracts.
 - The manager can approve or reject his pending tickets if exist.
 - The app shows the announcements and outages of the company if exist.
 - Multi-language-support (localization using GetX).
 
---------------------------

# How to Run

1. Clone the repository.
2. Run `flutter pub get` to install dependencies.                  
3. Run `flutter run` to start the app.                                                
- **Note**: the flutter version used is Flutter 3.27.4 • Dart 3.6.2.

-------------------------- 

## **Packages Used**
- **get**: For state management using GetX ==> https://pub.dev/packages/get.
- **SharedPreferences**: For local data storage and offline support ==> https://pub.dev/packages/shared_preferences.
- **flutter_secure_storage**: For local data storage securely ==> https://pub.dev/packages/flutter_secure_storage.
- **cached_network_image**: library to load and cache network images ==> https://pub.dev/packages/cached_network_image.
- **skeletonizer**: For skeleton loading effect and enhance user experience during web or app loading. ==> https://pub.dev/packages/skeletonizer.
- **conditional_builder_null_safety**: ==> https://pub.dev/packages/conditional_builder_null_safety.
- **dio**: For Dealing with APIs ==> https://pub.dev/packages/dio.
- **file_picker**: ==> https://pub.dev/packages/file_picker
- **flutter_otp_text_field**: ==> https://pub.dev/packages/flutter_otp_text_field.
- **basic_utils**:  ==> https://pub.dev/packages/basic_utils.
- **intl**: ==> https://pub.dev/packages/intl.
- **jwt_decoder**: For decoding a json web token ==> https://pub.dev/packages/jwt_decoder.
- **path_provider**: For getting commonly used locations on host platform file systems ==> https://pub.dev/packages/path_provider.
- **open_file**: For opening files. ==> https://pub.dev/packages/open_file.
- **permission_handler**: ==> https://pub.dev/packages/permission_handler.
- **pull_to_refresh**: ==> https://pub.dev/packages/pull_to_refresh.
- **substring_highlight**: ==> https://pub.dev/packages/substring_highlight.
- **url_launcher**: Documentation ==> https://pub.dev/packages/url_launcher.
- **flutter_svg**: Documentation ==> https://pub.dev/packages/flutter_svg.
- **internet_connection_checker**: Documentation ==> https://pub.dev/packages/internet_connection_checker.
- **timezone**: Documentation: ==>  https://pub.dev/packages/timezone.
- **google_fonts**: Documentation ==> https://pub.dev/packages/google_fonts.
- **flutter_launcher_icons**: For updating the Flutter app's launcher icon => https://pub.dev/packages/flutter_launcher_icons.
  
-------

## Notes
- This branch includes assets and contracts features.
