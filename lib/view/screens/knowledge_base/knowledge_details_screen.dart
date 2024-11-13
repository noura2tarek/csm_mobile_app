import 'package:csm_app/view/widgets/custom_appbar.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:skeletonizer/skeletonizer.dart';
import '../../../controllers/knowledge_base/knowledge_details_controller.dart';
import '../../../data/data_source/static/lists/lists.dart';
import '../../../data/models/knowledge_model.dart';
import '../../widgets/knowledge_Base/kn_details_body.dart';

class KnowledgeDetailsScreen extends StatelessWidget {
  const KnowledgeDetailsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBar(title: '165'.tr),
      body: GetBuilder<KnowledgeDetailsControllerImp>(
        builder: (controller) {
          KnowledgeData? knowledgeDetailsData;
          if (controller.knowledgeDetailsData != null) {
            knowledgeDetailsData = controller.knowledgeDetailsData;
          } else {
            knowledgeDetailsData = dummyKnowledge;
          }
          return RefreshIndicator(
            onRefresh: controller.onRefresh,
            child: Skeletonizer(
              enabled: controller.isLoading,
              child: KnDetailsBody(knowledgeData: knowledgeDetailsData),
            ),
          );
        },
      ),
    );
  }
}
