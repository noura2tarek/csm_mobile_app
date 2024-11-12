import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../core/utils/app_colors.dart';
import '../../../data/models/knowledge_model.dart';
import 'knowledge_column.dart';

class KnowledgeCard extends StatelessWidget {
  const KnowledgeCard({
    super.key,
    required this.knowledge,
    required this.onTab,
    this.topPadding,
  });

  final KnowledgeData knowledge;
  final double? topPadding;
  final void Function()? onTab;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTab,
      child: Card(
        elevation: 0.0,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(8.0),
          side: const BorderSide(
            color: AppColors.grey,
            width: 1.0,
          ),
        ),
        margin:  EdgeInsetsDirectional.only(
          start: 10.0,
          end: 10.0,
          bottom: 10.0,
          top: topPadding ?? 0.0,
        ),
        child: Container(
          height: Get.height * 0.20,
          padding: const EdgeInsetsDirectional.symmetric(
            horizontal: 10.0,
            vertical: 20.0,
          ),
          width: Get.width,
          decoration: BoxDecoration(
            color: AppColors.white.withOpacity(0.8),
            borderRadius: const BorderRadius.all(Radius.circular(8.0)),
            boxShadow: [
              BoxShadow(
                color: Colors.grey.withOpacity(0.2),
                // Spread radius
                spreadRadius: 3,
                blurRadius: 4,
              ),
            ],
          ),
          child: KnowledgeColumn(knowledge: knowledge),
        ),
      ),
    );
  }
}
