import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../core/utils/app_colors.dart';
import '../../../core/utils/app_routes.dart';
import '../my_divider.dart';
import 'custom_drop_down_button.dart';
import 'custom_rich_text.dart';

class CustomOpColumn extends StatelessWidget {
  const CustomOpColumn({
    super.key,
    required this.descriptionController,
    this.operationalVisibility = false,
    this.onChanged,
    required this.urgencyValue,
    required this.urgencyOptions,
    this.categoryName,
    this.subCategoryName,
    this.issueName,
    this.starVisible = true,
  });

  final TextEditingController descriptionController;
  final bool operationalVisibility;
  final void Function(String?)? onChanged;
  final String urgencyValue;
  final List<String> urgencyOptions;
  final String? categoryName;
  final String? subCategoryName;
  final String? issueName;
  final bool starVisible;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        /*-------- Rich text - Description  -------*/
        Padding(
          padding: const EdgeInsetsDirectional.only(start: 18.0, top: 20.0),
          child: CustomRichText(
            text: '34'.tr,
            starVisible: starVisible,
          ),
        ),
        const SizedBox(
          height: 10.0,
        ),
        /*-------- Description Text field widget -------*/
        Padding(
          padding: const EdgeInsetsDirectional.symmetric(horizontal: 18.0),
          child: DescriptionTextField(descriptionController: descriptionController),
        ),
        const SizedBox(
          height: 20.0,
        ),
        const MyDivider(
          horizontalPadding: 0.0,
        ),
        const SizedBox(
          height: 20.0,
        ),
        /*-------- Urgency Rich text -------*/
        Padding(
          padding: const EdgeInsetsDirectional.only(start: 18.0, bottom: 10.0),
          child: CustomRichText(
            text: '35'.tr,
          ),
        ),
        /*--------- Urgency Drop down button --------*/
        CustomDropDownButton(
          value: urgencyValue,
          options: urgencyOptions,
          onChanged: onChanged,
        ),
        const SizedBox(
          height: 20.0,
        ),
        const MyDivider(
          horizontalPadding: 0.0,
        ),
        /*-------- Digital categories text -------*/
        Visibility(
          visible: operationalVisibility,
          child: Padding(
            padding: const EdgeInsetsDirectional.only(start: 18.0, top: 20.0),
            child: Text(
              '63'.tr,
              style: Theme.of(context)
                  .textTheme
                  .bodyMedium
                  ?.copyWith(fontSize: 16.0),
            ),
          ),
        ),
        /*-------- Items of Digital categories -------*/
        Visibility(
          visible: operationalVisibility,
          child: GestureDetector(
            onTap: () {
              //nav to select category screen
              Get.offNamed(AppRoutes.selectCategoryRoute);
            },
            child: Container(
              margin: const EdgeInsetsDirectional.all(20.0),
              padding: const EdgeInsetsDirectional.symmetric(
                horizontal: 8.0,
                vertical: 10.0,
              ),
              height: 43.0,
              width: MediaQuery.of(context).size.width / 1.1,
              decoration: BoxDecoration(
                  border: Border.all(color: AppColors.grey),
                  borderRadius: BorderRadius.circular(4.0)),
              child: Row(
                children: [
                  Text(
                    categoryName ?? "Category Name",
                    overflow: TextOverflow.ellipsis,
                    maxLines: 1,
                    style: Theme.of(context).textTheme.bodySmall,
                  ),
                  const Padding(
                    padding: EdgeInsetsDirectional.symmetric(horizontal: 3.0),
                    child: Icon(
                      Icons.arrow_forward_ios,
                      color: AppColors.grey3,
                      size: 10.0,
                    ),
                  ),
                  Expanded(
                    flex: 1,
                    child: Text(
                      subCategoryName ?? "Sub Category name",
                      overflow: TextOverflow.ellipsis,
                      maxLines: 1,
                      textAlign: TextAlign.center,
                      style: Theme.of(context).textTheme.bodySmall,
                    ),
                  ),
                  const Padding(
                    padding: EdgeInsetsDirectional.symmetric(horizontal: 3.0),
                    child: Icon(
                      Icons.arrow_forward_ios,
                      color: AppColors.grey3,
                      size: 10.0,
                    ),
                  ),
                  Expanded(
                    flex: 2,
                    child: Text(
                      issueName ?? 'Issue Name',
                      overflow: TextOverflow.ellipsis,
                      maxLines: 1,
                      style: Theme.of(context).textTheme.bodySmall,
                    ),
                  ),
                  const Icon(
                    Icons.arrow_forward_ios,
                    color: AppColors.grey2,
                    size: 18.0,
                  ),
                ],
              ),
            ),
          ),
        ),
        Visibility(
          visible: operationalVisibility,
          child: const MyDivider(
            horizontalPadding: 0.0,
          ),
        ),
      ],
    );
  }
}

//
/*--------------- Description text field widget --------------*/
class DescriptionTextField extends StatelessWidget {
  const DescriptionTextField({
    super.key,
    required this.descriptionController,
  });

  final TextEditingController descriptionController;

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      controller: descriptionController,
      keyboardType: TextInputType.text,
      cursorHeight: 25.0,
      maxLines: 2,
      validator: (value) => value!.trim().isEmpty ? '180'.tr : null,
      decoration: InputDecoration(
        border: OutlineInputBorder(
          borderSide: BorderSide(color: AppColors.grey.withValues(alpha: 0.7)),
        ),
        enabledBorder: OutlineInputBorder(
          borderSide: BorderSide(color: AppColors.grey.withValues(alpha: 0.7)),
        ),
      ),
    );
  }
}
