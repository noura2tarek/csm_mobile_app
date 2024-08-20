import 'package:csm_app/core/utils/app_colors.dart';
import 'package:flutter/material.dart';
import '../../../core/utils/app_images.dart';

class EmptyTickets extends StatelessWidget {
  const EmptyTickets({super.key, required this.text});

  final String text;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Padding(
            padding: const EdgeInsetsDirectional.only(top: 15.0),
            child: Image.asset(
              Assets.imagesEmptyList,
              height: 140.0,
              width: 220.0,
              fit: BoxFit.cover,
              filterQuality: FilterQuality.high,
            ),
          ),
          const SizedBox(
            height: 5.0,
          ),
          Text(
            text,
            textAlign: TextAlign.center,
            style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                  color: AppColors.black,
                  fontWeight: FontWeight.w500,
                ),
          ),
        ],
      ),
    );
  }
}
