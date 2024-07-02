import 'package:csm_app/core/utils/app_images.dart';
import 'package:csm_app/core/utils/app_routes.dart';
import 'package:csm_app/core/utils/app_styles.dart';
import 'package:flutter/material.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_navigation/get_navigation.dart';
import '../../../core/utils/app_colors.dart';

// make it with controller
//home screen for customer
class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int currentIndex = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        // user name
        title: const Text(
          "Hello,  Noura",
        ),
        leading: Padding(
          padding: const EdgeInsets.only(left: 18.0),
          child: GestureDetector(
            child: Image.asset(
              Assets.imagesChat,
              width: 23.0,
              height: 23.0,
            ),
            onTap: () {
              // nav to chat page
              // live chat between client and assignee
            },
          ),
        ),
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 18.0),
            child: GestureDetector(
              onTap: () {
                // navigate to profile screen
              },
              child: Image.asset(
                Assets.imagesProfileIcon,
                width: 32.0,
                height: 32.0,
              ),
            ),
          ),
        ],
        bottom: PreferredSize(
          preferredSize: const Size(double.infinity, 60.0),
          child: Container(
            color: AppColors.primaryColor,
            alignment: Alignment.center,
            padding:
                const EdgeInsets.symmetric(horizontal: 14.0, vertical: 14.0),
            child: GestureDetector(
              onTap: () {
                // nav to search screen
              },
              child: Container(
                padding:
                    const EdgeInsets.only(left: 14.0, top: 14.0, bottom: 14.0),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(16.0),
                  color: AppColors.white.withOpacity(0.2),
                ),
                child: Row(
                  children: [
                    Icon(
                      Icons.search,
                      color: AppColors.white.withOpacity(0.7),
                    ),
                    const SizedBox(
                      width: 10.0,
                    ),
                    Text(
                      "Search for services and knowledge base",
                      style: AppStyles.dmSansRegularStyle14(
                          color: AppColors.white.withOpacity(0.7)),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
      body: Column(
          children: [
            Padding(
              padding: const EdgeInsets.only(left: 21.0, top: 21.0),
              child: Row(
                children: [
                  GestureDetector(
                    onTap: () {
                      // nav to choose ticket type page
                     Get.toNamed(AppRoutes.chooseTicketTypeRoute);
                    },
                    child: Column(
                      children: [
                        CircleAvatar(
                          backgroundColor: AppColors.lightRedColor,
                          radius: 41.0,
                          child: Image.asset(Assets.imagesRequestIcon, width: 33.0, height: 28.0,),
                        ),
                        const SizedBox(
                          height: 10.0,
                        ),
                        Text(
                          "Create\nTicket",
                          style: AppStyles.poppinsMediumStyle13(),
                          textAlign: TextAlign.center,
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(width: 15.0,),
                  GestureDetector(
                    onTap: () {
                      // nav to quick ticket page
                    },
                    child: Column(
                      children: [
                        CircleAvatar(
                          backgroundColor: AppColors.lightPurple,
                          radius: 41.0,
                          child: Image.asset(Assets.imagesIncidentIcon, width: 37.0, height: 37.0,),
                        ),
                        const SizedBox(
                          height: 10.0,
                        ),
                        Text(
                          "Quick\nTicket",
                          style: AppStyles.poppinsMediumStyle13(),
                          textAlign: TextAlign.center,
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(width: 15.0,),
                  GestureDetector(
                    onTap: () {
                      // nav to knowledge base
                    },
                    child: Column(
                      children: [
                        CircleAvatar(
                          backgroundColor: AppColors.lightPurple,
                          radius: 41.0,
                          child: Image.asset(Assets.imagesBookIcon, width: 43.5, height: 43.5,),
                        ),
                        const SizedBox(
                          height: 15.0,
                        ),
                        Text(
                          "Knowledge\nBase",
                          style: AppStyles.poppinsMediumStyle13(),
                          textAlign: TextAlign.center,
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            SizedBox(height: 14.0, child: Container(color:AppColors.lightWhite,),),
            const SizedBox(height: 25.0),
             Padding(
              padding: const EdgeInsets.symmetric(horizontal: 21.0),
              child: Row(
                children: [
                  Text("My Open Tickets", style: AppStyles.poppinsStyle18,),
                  const Spacer(),
                  TextButton(onPressed: (){}, child: Text("View All", style: AppStyles.poppinsRegularStyle14(),)),
                  
                ],
              ),
            ),

            const SizedBox(height: 25.0),

            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 21.0),
              child: Row(
                children: [
                  Text("My Approvals", style: AppStyles.poppinsStyle18,),
                  const Spacer(),
                  TextButton(onPressed: (){}, child: Text("View All", style: AppStyles.poppinsRegularStyle14(),)),

                ],
              ),
            ),
          ],
        ),

      bottomNavigationBar: BottomNavigationBar(
        onTap: (value) {
          // setState(() {
          //   currentIndex = value;
          //
          // });
        },
        items: const [
          BottomNavigationBarItem(
              icon: Icon(Icons.home_outlined), label: "Home"),
          BottomNavigationBarItem(
              icon: Icon(Icons.announcement_outlined), label: "Announcements"),
          BottomNavigationBarItem(
              icon: Icon(Icons.apps_outage_outlined), label: "Outages"),
          BottomNavigationBarItem(
              icon: Icon(Icons.notifications_outlined), label: "Notifications"),
          BottomNavigationBarItem(icon: Icon(Icons.menu), label: "More"),
        ],
      ),
    );
  }
}
