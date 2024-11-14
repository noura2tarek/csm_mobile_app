// import 'package:csm_app/view/widgets/custom_button.dart';
// import 'package:flutter/material.dart';
// import 'package:get/get.dart';
// import '../../../core/utils/app_colors.dart';
// import '../../../core/utils/app_routes.dart';
//
// // when agent / admin users tyy to login in to app, this page will appear
// class NotAuthorizedScreen extends StatelessWidget {
//   const NotAuthorizedScreen({super.key});
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       body: SafeArea(
//         child: Center(
//           child: Padding(
//             padding: const EdgeInsetsDirectional.all(20.0),
//             child: Column(
//               mainAxisAlignment: MainAxisAlignment.center,
//               children: [
//                 const Icon(
//                   Icons.error_outline_outlined,
//                   color: AppColors.redColor,
//                   size: 60.0,
//                 ),
//                 const SizedBox(
//                   height: 20.0,
//                 ),
//                 Padding(
//                   padding:
//                       const EdgeInsetsDirectional.symmetric(horizontal: 8.0),
//                   child: Text(
//                     '70'.tr,
//                     textAlign: TextAlign.center,
//                     style: Theme.of(context).textTheme.titleLarge,
//                   ),
//                 ),
//                 const SizedBox(
//                   height: 10.0,
//                 ),
//                 Padding(
//                   padding:
//                       const EdgeInsetsDirectional.symmetric(horizontal: 8.0),
//                   child: Text(
//                     '71'.tr,
//                     textAlign: TextAlign.center,
//                     style: Theme.of(context).textTheme.bodyLarge!.copyWith(
//                           fontWeight: FontWeight.w500,
//                           fontSize: 18.0,
//                         ),
//                   ),
//                 ),
//                 const SizedBox(
//                   height: 40.0,
//                 ),
//                 /*------- Back to Login Button -------*/
//                 CustomButton(
//                   buttonText: '95'.tr,
//                   width: 155.0,
//                   borderRadius: 4.0,
//                   onPressed: () {
//                     Get.offNamed(AppRoutes.loginRoute);
//                   },
//                 ),
//               ],
//             ),
//           ),
//         ),
//       ),
//     );
//   }
// }
