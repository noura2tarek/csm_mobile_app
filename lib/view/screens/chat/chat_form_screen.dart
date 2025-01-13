// import 'package:csm_app/view/widgets/custom_appbar.dart';
// import 'package:csm_app/view/widgets/quick_ticket/custom_drop_down_button.dart';
// import 'package:flutter/material.dart';
// import 'package:get/get.dart';
// import '../../widgets/auth/custom_form_field.dart';
// import '../../widgets/custom_button.dart';
// import '../../widgets/quick_ticket/custom_rich_text.dart';
//
// class ChatFormScreen extends StatelessWidget {
//   ChatFormScreen({super.key});
//
//   final TextEditingController phoneController = TextEditingController();
//   final formKey = GlobalKey<FormState>();
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: CustomAppBar(
//         title: '84'.tr,
//       ),
//       body: Center(
//         child: SingleChildScrollView(
//           child: Form(
//             key: formKey,
//             child: Padding(
//               padding: const EdgeInsetsDirectional.all(20.0),
//               child: Column(
//                 mainAxisAlignment: MainAxisAlignment.center,
//                 crossAxisAlignment: CrossAxisAlignment.start,
//                 children: [
//                   /* ------------- Strings ------------- */
//                   Text(
//                     '85'.tr,
//                     style: Theme.of(context).textTheme.headlineLarge,
//                   ),
//                   const SizedBox(
//                     height: 10.0,
//                   ),
//                   Text(
//                     '86'.tr,
//                     style: Theme.of(context)
//                         .textTheme
//                         .bodySmall!
//                         .copyWith(fontWeight: FontWeight.w500, fontSize: 14.0),
//                   ),
//                   const SizedBox(
//                     height: 25.0,
//                   ),
//                   /* ------------ Mobile number Rich Text ---------- */
//                   CustomRichText(
//                     text: '87'.tr,
//                   ),
//                   const SizedBox(
//                     height: 10.0,
//                   ),
//                   /* ------------ Mobile number Text Field ---------- */
//                   CustomFormField(
//                     height: 50.0,
//                     borderRadius: 4.0,
//                     controller: phoneController,
//                     hintText: '88'.tr,
//                     keyboardType: TextInputType.text,
//                     validatorMethod: (value) {
//                       if (value!.isEmpty) {
//                         return '89'.tr;
//                       } else {
//                         return null;
//                       }
//                     },
//                   ),
//                   const SizedBox(
//                     height: 20.0,
//                   ),
//                   /* ------------ Service Type rich text ---------- */
//                   CustomRichText(
//                     text: '90'.tr,
//                   ),
//                   const SizedBox(
//                     height: 10.0,
//                   ),
//                   /* ------------ Service Drop Down button ---------- */
//                   CustomDropDownButton(
//                     horizontalPadding: 0.0,
//                     width: double.infinity,
//                     value: '91'.tr,
//                     options: [
//                       '91'.tr,
//                       'request', // edit with service data
//                       'incident'
//                     ],
//                     onChanged: (v) {},
//                   ),
//                   const SizedBox(
//                     height: 20.0,
//                   ),
//                   /* ------------ Question rich text ---------- */
//                   CustomRichText(
//                     text: '92'.tr,
//                   ),
//                   const SizedBox(
//                     height: 10.0,
//                   ),
//                   /* ------------ Question Drop down button ---------- */
//                   CustomDropDownButton(
//                     horizontalPadding: 0.0,
//                     width: double.infinity,
//                     value: '93'.tr,
//                     options: [
//                       '93'.tr,
//                       'Question1', // edit with question list
//                       'Question2'
//                     ],
//                     onChanged: (v) {},
//                   ),
//                   const SizedBox(
//                     height: 35.0,
//                   ),
//
//                   /* ------------ Start Chat button ---------- */
//                   CustomButton(
//                     onPressed: () {
//                       if (formKey.currentState!.validate()) {}
//                     },
//                     buttonText: '94'.tr,
//                   ),
//                 ],
//               ),
//             ),
//           ),
//         ),
//       ),
//     );
//   }
// }
