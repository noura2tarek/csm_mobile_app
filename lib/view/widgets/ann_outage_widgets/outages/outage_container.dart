import 'package:flutter/material.dart';
import '../../../../core/utils/app_colors.dart';

class OutageContainer extends StatelessWidget {
  const OutageContainer(
      {super.key,
      required this.text,
      required this.firstColor,
      required this.secondColor});

  final Color firstColor;
  final Color secondColor;
  final String text;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Container(
          width: 5.0,
          height: 60.0,
          padding: const EdgeInsetsDirectional.all(10.0),
          decoration: BoxDecoration(
            //approve
            color: firstColor,
          ),
        ),
        Expanded(
          child: Container(
            height: 60.0,
            alignment: Alignment.center,
            padding: const EdgeInsetsDirectional.all(10.0),
            decoration: BoxDecoration(
              color: secondColor,
            ),
            child: Text(
              text,
              style: Theme.of(context).textTheme.bodyMedium!.copyWith(
                    color: AppColors.black,
                  ),
            ),
          ),
        ),
      ],
    );
  }
}
