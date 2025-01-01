import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:substring_highlight/substring_highlight.dart';
import '../../../core/utils/app_colors.dart';
import '../my_divider.dart';

class AutoCompleteField extends StatelessWidget {
  AutoCompleteField({
    super.key,
    required this.items,
    required this.sTextEditingController,
    required this.languageValue,
    required this.onChangedF,
    required this.onSubmittedF,
    required this.onSelectedF,
    this.cancelIconVisibility = false,
    required this.cancelIconOnPressed,
  });

  final List<String> items;
  TextEditingController sTextEditingController;
  final String languageValue;
  final void Function(String)? onChangedF;
  final void Function(String)? onSubmittedF;
  final void Function(String)? onSelectedF;
  final bool cancelIconVisibility;
  final void Function({required TextEditingController controller})
      cancelIconOnPressed;

  @override
  Widget build(BuildContext context) {
    return Autocomplete(
      optionsBuilder: (TextEditingValue textEditingValue) {
        if (textEditingValue.text.isEmpty) {
          return const Iterable<String>.empty();
        } else {
          return items
              .where((word) => word
                  .toLowerCase()
                  .contains(textEditingValue.text.toLowerCase()))
              .toList();
        }
      },
      fieldViewBuilder:
          (context, textEditingController, focusNode, onEditingComplete) {
        sTextEditingController = textEditingController;
        return TextField(
          keyboardType: TextInputType.text,
          controller: textEditingController,
          focusNode: focusNode,
          onEditingComplete: onEditingComplete,
          cursorColor: AppColors.white.withValues(alpha: 0.7),
          style: Theme.of(context).textTheme.bodyMedium!.copyWith(
                color: AppColors.white,
                fontSize: 16.0,
              ),
          onSubmitted: onSubmittedF,
          onChanged: onChangedF,
          decoration: InputDecoration(
            border: InputBorder.none,
            hintText: '10'.tr,
            hintStyle: Theme.of(context).textTheme.bodySmall!.copyWith(
                  fontSize: 16.0,
                  color: AppColors.white.withValues(alpha: 0.7),
                ),
            suffixIcon: Visibility(
              visible: cancelIconVisibility,
              child: IconButton(
                onPressed: () {
                  cancelIconOnPressed(controller: sTextEditingController);
                },
                icon: const Icon(
                  Icons.cancel_outlined,
                  color: AppColors.white,
                  size: 22.0,
                ),
              ),
            ),
          ),
        );
      },
      onSelected: onSelectedF,
      optionsViewBuilder: (context, void Function(String) onSelected,
          Iterable<String> options) {
        return Directionality(
          textDirection: languageValue == "English"
              ? TextDirection.ltr
              : TextDirection.rtl,
          child: SizedBox(
            width: double.infinity,
            child: Material(
              elevation: 4.0,
              color: AppColors.white,
              child: ListView.separated(
                itemBuilder: (context, index) {
                  final option = options.elementAt(index);
                  return Directionality(
                    textDirection: languageValue == "English"
                        ? TextDirection.ltr
                        : TextDirection.rtl,
                    child: Padding(
                      padding: const EdgeInsetsDirectional.symmetric(
                          horizontal: 56.0),
                      child: ListTile(
                        title: SubstringHighlight(
                          text: option.toString(),
                          textStyle: const TextStyle(
                            fontSize: 17.0,
                            color: AppColors.black,
                          ),
                          term: sTextEditingController.text,
                          textStyleHighlight: const TextStyle(
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        onTap: () {
                          onSelected(option.toString());
                        },
                      ),
                    ),
                  );
                },
                separatorBuilder: (context, index) => const Padding(
                  padding: EdgeInsets.symmetric(vertical: 0.5),
                  child: MyDivider(horizontalPadding: 0.0),
                ),
                itemCount: options.length,
              ),
            ),
          ),
        );
      },
    );
  }
}
