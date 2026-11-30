import 'package:flutter/material.dart';
import 'package:weatherly/core/theme/app_color.dart';
import 'package:weatherly/view/widget/custom_back_button.dart';
import 'package:weatherly/view/widget/custom_text_form.dart';

class CustomSearch extends StatelessWidget {
  const CustomSearch({
    super.key,
    required this.controller,
    required this.onChanged,
    required this.onSubmitted,
  });

  final TextEditingController controller;
  final ValueChanged<String> onChanged;
  final ValueChanged<String> onSubmitted;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.only(bottom: 20, top: 10),
      color: ApprimaryColor.primaryColor,
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          CustomBackButton(
            onPressed: () {
              FocusScope.of(context).unfocus();
              Navigator.pop(context);
            },
            size: 24,
          ),
          Expanded(
            child: CustomTextForm(
              controller: controller,
              onFieldSubmitted: (value) {
                FocusScope.of(context).unfocus();
                onSubmitted(value);
              },
              onChanged: onChanged,
              text: 'ابحث عن مدينتك',
              textType: TextInputType.text,
              iconButton: IconButton(
                onPressed: () {
                  FocusScope.of(context).unfocus();
                  onSubmitted(controller.text);
                },
                icon: const Icon(Icons.search),
              ),
            ),
          ),
          const SizedBox(width: 10),
        ],
      ),
    );
  }
}
