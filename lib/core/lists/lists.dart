import 'package:csm_app/core/middleWare/auth_middleWare.dart';
import 'package:csm_app/core/utils/app_routes.dart';
import 'package:csm_app/view/screens/announcements/announcements.dart';
import 'package:csm_app/view/screens/auth/forgot_password/forget_password_screen.dart';
import 'package:csm_app/view/screens/auth/forgot_password/reset_password_screen.dart';
import 'package:csm_app/view/screens/auth/forgot_password/success_reset_password.dart';
import 'package:csm_app/view/screens/auth/forgot_password/verify_code_screen.dart';
import 'package:csm_app/view/screens/auth/login_screen.dart';
import 'package:csm_app/view/screens/auth/not_authorized_screen.dart';
import 'package:csm_app/view/screens/chat/chat_form_screen.dart';
import 'package:csm_app/view/screens/home/create_ticket/create_incident/create_incident_screen.dart';
import 'package:csm_app/view/screens/home/create_ticket/create_incident/issue_questions_screen.dart';
import 'package:csm_app/view/screens/home/create_ticket/create_request/create_request_screen.dart';
import 'package:csm_app/view/screens/home/create_ticket/create_request/select_category_item_screen.dart';
import 'package:csm_app/view/screens/home/create_ticket/select_category/select_category_screen.dart';
import 'package:csm_app/view/screens/home/my_approvals_mg/approval_details_screen.dart';
import 'package:csm_app/view/screens/home/my_open_tickets/add_note_screen.dart';
import 'package:csm_app/view/screens/home/my_open_tickets/my_open_tickets.dart';
import 'package:csm_app/view/screens/home/home_screen.dart';
import 'package:csm_app/view/screens/home/quick_ticket/quick_ticket_screen.dart';
import 'package:csm_app/view/screens/layout/home_layout.dart';
import 'package:csm_app/view/screens/more/more_page.dart';
import 'package:csm_app/view/screens/notifications/notifications.dart';
import 'package:csm_app/view/screens/outages/outages.dart';
import 'package:flutter/material.dart';
import 'package:get/get_navigation/src/routes/get_route.dart';
import '../../view/screens/home/create_ticket/choose_ticket_type.dart';
import '../../view/screens/home/create_ticket/create_incident/select_incident_issue_screen.dart';
import '../../view/screens/home/my_open_tickets/request_details_screen.dart';
import '../../view/screens/home/create_ticket/select_category/select_sub_category_screen.dart';
import '../../view/screens/home/my_approvals_mg/my_approvals_screen.dart';
import '../../view/screens/more/settings_screen.dart';


// list of screens of bottom nav bar
// public list
List<Widget> screens = [
  HomeScreen(),
  AnnouncementsScreen(),
  OutagesScreen(),
  NotificationsScreen(),
  MoreScreen(),
];


// get pages routes list
List<GetPage<dynamic>>? getPages = [
  // auth
  GetPage(
    name: AppRoutes.loginRoute,
    page: () => LoginScreen(),
    middlewares: [AuthMiddleWare()]
  ),
  GetPage(
    name: AppRoutes.forgotPasswordRoute,
    page: () => ForgetPasswordScreen(),
  ),
  GetPage(
    name: AppRoutes.verifyCodeRoute,
    page: () => VerifyCodeScreen(),
  ),
  GetPage(
    name: AppRoutes.resetPasswordRoute,
    page: () => ResetPasswordScreen(),
  ),
  GetPage(
    name: AppRoutes.successResetPasswordRoute,
    page: () => SuccessResetPasswordScreen(),
  ),
  GetPage(
    name: AppRoutes.notAuthorizedRoute,
    page: () => NotAuthorizedScreen(),
  ),
  GetPage(
    name: AppRoutes.homeLayoutRoute,
    page: () => HomeLayout(),
  ),
  GetPage(
    name: AppRoutes.homeRoute,
    page: () => HomeScreen(),
  ),
  // ticket
  GetPage(
    name: AppRoutes.chooseTicketTypeRoute,
    page: () => ChooseTicketTypeScreen(),
  ),
  GetPage(
    name: AppRoutes.quickTicketRoute,
    page: () => QuickTicketScreen(),
  ),
  GetPage(
    name: AppRoutes.myOpenTicketsRoute,
    page: () => MyOpenTicketsScreen(),
  ),
  GetPage(
    name: AppRoutes.myApprovalsRoute,
    page: () => MyApprovalsScreen(),
  ),
  GetPage(
    name: AppRoutes.requestDetailsRoute,
    page: () => RequestDetailsScreen(),
  ),
  GetPage(
    name: AppRoutes.approvalDetailsRoute,
    page: () => ApprovalDetailsScreen(),
  ),
  GetPage(
    name: AppRoutes.selectCategoryRoute,
    page: () => SelectCategoryScreen(),
  ),
  GetPage(
    name: AppRoutes.selectSubCategoryRoute,
    page: () => SelectSubCategoryScreen(),
  ),
  GetPage(
    name: AppRoutes.selectIncidentIssueRoute,
    page: () => SelectIncidentIssue(),
  ),
   GetPage(
    name: AppRoutes.createIncidentDetailsRoute,
    page: () => CreateIncidentScreen(),
  ),
  GetPage(
    name: AppRoutes.selectCategoryItemRoute,
    page: () => SelectCategoryItemScreen(),
  ),
  GetPage(
    name: AppRoutes.issueQuestionsRoute,
    page: () => IssueQuestionsScreen(),
  ),
   GetPage(
    name: AppRoutes.createRequestRoute,
    page: () => CreateRequestScreen(),
  ),
  GetPage(
    name: AppRoutes.addNoteRoute,
    page: () => AddNoteScreen(),
  ),
  GetPage(
    name: AppRoutes.settingsRoute,
    page: () => SettingsScreen(),
  ),
  GetPage(
    name: AppRoutes.chatFormRoute,
    page: () => ChatFormScreen(),
 ),
];

