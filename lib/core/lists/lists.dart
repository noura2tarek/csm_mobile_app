import 'package:csm_app/core/utils/app_routes.dart';
import 'package:csm_app/view/screens/announcements/announcements.dart';
import 'package:csm_app/view/screens/auth/login_screen.dart';
import 'package:csm_app/view/screens/home/home_screen.dart';
import 'package:csm_app/view/screens/home/quick_ticket/quick_ticket.dart';
import 'package:csm_app/view/screens/layout/home_layout.dart';
import 'package:csm_app/view/screens/more/morePage.dart';
import 'package:csm_app/view/screens/notifications/notifications.dart';
import 'package:csm_app/view/screens/outages/outages.dart';
import 'package:flutter/material.dart';
import 'package:get/get_navigation/src/routes/get_route.dart';
import '../../view/screens/home/create_ticket/choose_ticket_type.dart';

// get pages routes list
List<GetPage<dynamic>>? getPages = [
  GetPage(
    name: AppRoutes.loginRoute,
    page: () => LoginScreen(),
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
    page: () => ChooseTicketType(),
  ),
  GetPage(
    name: AppRoutes.quickTicketRoute,
    page: () => QuickTicketScreen(),
  ),
];

// list of screens of bottom nav bar
// public list
List<Widget> screens = [
  HomeScreen(),
  AnnouncementsScreen(),
  OutagesScreen(),
  NotificationsScreen(),
  MoreScreen(),
];
