import 'package:csm_app/view/widgets/custom_appBar.dart';
import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../../widgets/quick_ticket/custom_options_column.dart';

// make it with Getx controller
class CreateIncidentScreen extends StatefulWidget {
  const CreateIncidentScreen({super.key});

  @override
  State<CreateIncidentScreen> createState() => _CreateIncidentScreenState();
}

class _CreateIncidentScreenState extends State<CreateIncidentScreen> {
  final descriptionController = TextEditingController();
  String urgencyValue = '37'.tr;
  List<String> urgencyOptions = ['37'.tr, '38'.tr];
  final List<PlatformFile> pickedFiles = [];
  final List<String> filesSizes = [];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBar(
        title: '65'.tr,
      ),
      body: CustomOptionsColumn(
        operationalVisibility: true,
        submitFunction: () {},
      ),
    );
  }
}
