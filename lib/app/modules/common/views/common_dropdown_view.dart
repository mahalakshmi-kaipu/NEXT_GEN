import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:next_gen/app/modules/common/constants/colors.dart';
import 'package:next_gen/app/modules/common/constants/ui_constants.dart';
import 'package:next_gen/app/modules/common/styles/styles.dart';

class CommonDropDownView extends StatelessWidget {
  final String? labelText;
  final String? hintText;
  final dynamic value;
  final List<DropdownMenuItem<dynamic>> items;
  final Function(dynamic)? onChanged;
  final String? errorText;
  final bool showAboveLabel;

  const CommonDropDownView({
    Key? key,
    this.labelText,
    this.hintText,
    this.value,
    required this.items,
    this.onChanged,
    this.errorText,
    this.showAboveLabel = true,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (labelText != null && showAboveLabel)
          Padding(
            padding: const EdgeInsets.only(bottom: k8),
            child: Text(
              '$labelText',
              style: textWith14FontW600(black),
            ),
          ),
        DropdownButtonFormField<dynamic>(
          value: value,
          items: items,
          onChanged: onChanged,
          selectedItemBuilder: (BuildContext context) {
            return items.map<Widget>((DropdownMenuItem<dynamic> item) {
              // Extract the text part if it's a Row (likely containing an icon)
              if (item.child is Row) {
                final row = item.child as Row;
                final textWidget = row.children.firstWhere(
                  (child) => child is Text,
                  orElse: () => item.child,
                );
                return textWidget;
              }
              return item.child;
            }).toList();
          },
          icon: const Icon(Icons.keyboard_arrow_down_rounded, color: black),
          decoration: InputDecoration(
            hintText: hintText,
            hintStyle: textWith14FontW400(grey1),
            contentPadding: const EdgeInsets.symmetric(
              horizontal: k16,
              vertical: k16,
            ),
            filled: true,
            fillColor: white,
            errorText: errorText,
            errorStyle: textWith12FontW400(errorColor),
            enabledBorder: OutlineInputBorder(
                borderSide: BorderSide(color: grey2.withOpacity(0.5), width: 1),
                borderRadius: BorderRadius.circular(k12)),
            focusedBorder: OutlineInputBorder(
                borderSide: const BorderSide(color: grey2, width: 1),
                borderRadius: BorderRadius.circular(k12)),
            border: OutlineInputBorder(
                borderSide: BorderSide(color: grey2.withOpacity(0.5), width: 1),
                borderRadius: BorderRadius.circular(k12)),
          ),
          dropdownColor: white,
          borderRadius: BorderRadius.circular(k12),
        ),
      ],
    );
  }
}
