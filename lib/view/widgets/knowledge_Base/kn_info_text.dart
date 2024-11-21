import 'package:csm_app/core/functions/functions.dart';
import 'package:flutter/material.dart';
import '../ticket_details/info_custom_text.dart';

class KnInfoText extends StatelessWidget {
  const KnInfoText({super.key, required this.text});

  final String text;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsetsDirectional.only(bottom: 15.0, end: 15.0),
      child: InfoCustomText(
        text: text.endsWith('?') ? capitalize(text) : '${capitalize(text)}.',
      ),
    );
  }
}
