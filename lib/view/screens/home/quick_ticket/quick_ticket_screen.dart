import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../widgets/custom_appBar.dart';
import '../../../widgets/myDivider.dart';
import '../../../widgets/quick_ticket/custom_drop_down_button.dart';
import '../../../widgets/quick_ticket/custom_options_column.dart';
import '../../../widgets/quick_ticket/custom_rich_text.dart';


// make it with getx controller
class QuickTicketScreen extends StatefulWidget {
  const QuickTicketScreen({super.key});

  @override
  State<QuickTicketScreen> createState() => _QuickTicketScreenState();
}

class _QuickTicketScreenState extends State<QuickTicketScreen> {
  ///?
  String ticketTypeValue = '30'.tr;

  ///list of types ticketOptions
  List<String> ticketOptions = ['30'.tr, '31'.tr];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBar(
        title: '32'.tr,
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            /*-------- Rich text - Choose Ticket type  -------*/
            Padding(
              padding: const EdgeInsetsDirectional.only(
                  start: 18.0, top: 20.0, bottom: 10.0),
              child: CustomRichText(
                text: '33'.tr,
              ),
            ),
            /*-------- Drop down button - Choose Ticket type  -------*/
            CustomDropDownButton(
              value: ticketTypeValue,
              options: ticketOptions,
              onChanged: (value) {
                if (value != null) {
                  setState(() {
                    ticketTypeValue = value;
                  });
                }
              },
            ),
            const SizedBox(
              height: 20.0,
            ),
            const MyDivider(
              horizontalPadding: 0.0,
            ),
            // options
            CustomOptionsColumn(
              submitFunction: () {},
            ),
          ],
        ),
      ),
    );
  }
}
