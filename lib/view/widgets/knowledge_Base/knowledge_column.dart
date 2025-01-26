import 'package:csm_app/core/functions/functions.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../core/utils/app_images.dart';
import '../../../data/models/knowledge_model.dart';
import 'knowledge_text.dart';

class KnowledgeColumn extends StatelessWidget {
  const KnowledgeColumn({
    super.key,
    required this.knowledge,
    this.articleSize = 11.5,
  });

  final KnowledgeData knowledge;
  final double? articleSize;

  @override
  Widget build(BuildContext context) {
    String? title;
    String? subTitle;
    ///////////////////////
    switch (knowledge.knowledgeType) {
      case 'how-to':
        title = knowledge.question;
        subTitle = knowledge.answer;
        break;
      case 'problem-and-resolution':
        title = knowledge.problem;
        subTitle = knowledge.resolution;
        break;
      case 'known-error':
        title = knowledge.error;
        subTitle = knowledge.rootCause;
        break;
      default:
        title = 'Question';
        subTitle = 'answer';
        break;
    }
    /////////////////////////
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        //-- First row --//
        // Question and icon //
        Row(
          children: [
            Padding(
              padding: const EdgeInsetsDirectional.only(end: 6.0),
              child: Image.asset(
                Assets.openBookIcon,
                height: 20.0,
                width: 20.0,
              ),
            ),
            Expanded(
              child: KnowledgeText(
                text: capitalize(title ?? ""),
              ),
            ),
          ],
        ),
        const SizedBox(
          height: 10.0,
        ),
        //-- Knowledge solution text --//
        Expanded(
          child: Text(
            '${capitalize(subTitle ?? "")}.',
            overflow: TextOverflow.ellipsis,
            maxLines: 2,
            style: Theme.of(context).textTheme.bodySmall!.copyWith(
                  fontWeight: FontWeight.w400,
                  fontSize: 14.0,
                ),
          ),
        ),
        const SizedBox(height: 5.0),
        //--  created from text --//
        if (knowledge.createdFrom != null && knowledge.createdFrom!.isNotEmpty)
          Row(
            children: [
              Text(
                '${'168'.tr}: ${knowledge.guiId} • ',
                style: Theme.of(context).textTheme.bodySmall?.copyWith(
                      fontSize: articleSize,
                    ),
              ),
              Text(
                '${'169'.tr} ',
                style: Theme.of(context)
                    .textTheme
                    .bodySmall
                    ?.copyWith(fontSize: articleSize),
              ),
              // keep the text direction to ltr (date is in english)
              Directionality(
                textDirection: TextDirection.ltr,
                child: Text(
                  '${knowledge.createdFrom}',
                  style: Theme.of(context).textTheme.bodySmall?.copyWith(
                        fontSize: articleSize,
                      ),
                ),
              ),
            ],
          ),
      ],
    );
  }
}
