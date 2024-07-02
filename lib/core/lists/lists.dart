import 'package:csm_app/core/utils/app_routes.dart';
import 'package:csm_app/view/screens/auth/login_screen.dart';
import 'package:csm_app/view/screens/home/home_screen.dart';
import 'package:get/get_navigation/src/routes/get_route.dart';

import '../../view/screens/home/create_ticket/choose_ticket_type.dart';

// get pages routes list
List<GetPage<dynamic>>? getPages =[
   GetPage(name: AppRoutes.loginRoute, page: () => LoginScreen(),),
   GetPage(name: AppRoutes.homeRoute, page: () => HomeScreen(),),
   // ticket
   GetPage(name: AppRoutes.chooseTicketTypeRoute, page: () => ChooseTicketType(),),
];