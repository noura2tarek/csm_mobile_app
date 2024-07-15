import 'package:flutter/material.dart';
import '../../../core/utils/app_colors.dart';
import '../../../core/utils/app_styles.dart';

class OutageCard extends StatelessWidget {
  const OutageCard({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        RichText(
          text: TextSpan(
            children: <TextSpan>[
              TextSpan(
                  text: "ATTENTION:  ",
                  style: AppStyles.poppinsBoldStyle16()),
              TextSpan(
                text: 'We are facing issues with our E-Mail',
                style: AppStyles.poppinsMediumStyle16(
                    color: AppColors.primaryColor),
              ),
            ],
          ),
        ),
        const SizedBox(
          height: 25.0,
        ),
        Container(
          padding: const EdgeInsetsDirectional.all(10.0),
          decoration: BoxDecoration(
            color: Color(0xffeaf1e9),
            borderRadius: BorderRadius.circular(10.0),
          ),
          child: Text(
            "No system is reporting an issue",
            style: AppStyles.poppinsRegularStyle15(
                color: AppColors.black),
          ),
        ),
        const SizedBox(
          height: 10.0,
        ),
        Container(
          padding: const EdgeInsetsDirectional.all(10.0),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(10.0),
            color: Color(0xffffcaca).withOpacity(0.6),
          ),
          child: Text(
            "We are facing issues with our E-Mail Services",
            style: AppStyles.poppinsRegularStyle15(
                color: AppColors.black),
          ),
        ),
      ],
    );
  }
}
