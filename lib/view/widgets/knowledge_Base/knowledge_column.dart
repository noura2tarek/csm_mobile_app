import 'package:flutter/material.dart';
import '../../../core/utils/app_images.dart';
import '../../../data/models/knowledge_model.dart';

class KnowledgeColumn extends StatelessWidget {
  const KnowledgeColumn({
    super.key,
    required this.knowledge,
    this.articleSize = 11.5,
    this.imageVisibility = true,
  });

  final KnowledgeData knowledge;
  final double? articleSize;
  final bool imageVisibility;

  @override
  Widget build(BuildContext context) {
    String? title;
    String? subTitle;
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
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        //-- First row --//
        // Question and icon //
        if (imageVisibility)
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
                child: Text(
                  title ?? "",
                  overflow: TextOverflow.ellipsis,
                  maxLines: 2,
                  style: Theme.of(context).textTheme.bodySmall!.copyWith(
                        fontSize: 14.0,
                        fontWeight: FontWeight.w500,
                      ),
                ),
              ),
            ],
          ),
        if (!imageVisibility)
          Text(
            title ?? "",
            overflow: TextOverflow.ellipsis,
            maxLines: 2,
            style: Theme.of(context).textTheme.bodySmall!.copyWith(
                  fontSize: 14.0,
                  fontWeight: FontWeight.w500,
                ),
          ),
        const SizedBox(
          height: 10.0,
        ),
        //-- Knowledge solution text --//
        Expanded(
          child: Text(
            '$subTitle.',
            overflow: TextOverflow.ellipsis,
            maxLines: 2,
            style: Theme.of(context).textTheme.bodySmall!.copyWith(
                  fontWeight: FontWeight.w400,
                  fontSize: 14.0,
                ),
          ),
        ),
        //--  created from text --//
        //if (createdFrom != null && createdFrom!.isNotEmpty)
        Text(
          'Article: ${knowledge.guiId} • Published: ${knowledge.createdFrom}',
          style: Theme.of(context)
              .textTheme
              .bodySmall
              ?.copyWith(fontSize: articleSize),
        ),
      ],
    );
  }
}
