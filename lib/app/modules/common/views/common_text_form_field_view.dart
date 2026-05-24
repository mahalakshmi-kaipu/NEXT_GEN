import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:form_field_validator/form_field_validator.dart';
import 'package:get/get.dart';
import 'package:next_gen/app/modules/common/constants/colors.dart';
import 'package:next_gen/app/modules/common/constants/ui_constants.dart';
import 'package:next_gen/app/modules/common/styles/styles.dart';

class CommonTextFormFieldView extends GetView {
  final Function(String?)? onSaved;
  final Function(String?)? onChange;
  final int decimalPlaces;
  final AutovalidateMode? autoValidateMode;
  final TextInputType? keyboardType;
  final MultiValidator validator;
  final bool obscureText;
  final double? prefixIconPadding;
  final Widget? prefixIcon;
  final bool showAboveLabel;
  final Widget? suffixIcon;
  final double suffixIconPadding;
  final double? contentPadding;
  final String? labelText;
  final TextStyle? labelStyle;
  final TextStyle? errorStyle;
  final Widget? labelIcon;
  final String? hintText;
  final String? helperText;
  final String? errorText;
  final String? inputType;
  final bool? isEnable;
  final Color? fillColor;
  final int? maxLines;
  final Color hintTextColor;
  final Color borderColor;
  final bool? contentPaddingRequired;
  final double suffixIconTopPadding;
  final double suffixIconBottomPadding;
  final TextInputAction? textInputAction;
  final TextCapitalization textCapitalization;
  final TextStyle? hintTextStyle;
  final bool? isReadOnly;

  TextEditingController? editingController;

  final int? maxLength;

  final FocusNode? focusNode;
  final Function(String?)? onFieldSubmitted;
  final bool autofocus;
  final bool applyCustomStyle;

  CommonTextFormFieldView({
    Key? key,
    this.isEnable = true,
    this.isReadOnly = false,
    this.fillColor = white,
    this.decimalPlaces = 2,
    this.onSaved,
    this.prefixIconPadding = 0,
    this.prefixIcon = const SizedBox.shrink(),
    this.editingController,
    this.onChange,
    this.errorStyle,
    this.showAboveLabel = true,
    this.autoValidateMode = AutovalidateMode.onUserInteraction,
    this.keyboardType = TextInputType.text,
    this.textCapitalization = TextCapitalization.none,
    this.obscureText = false,
    this.suffixIcon = const SizedBox.shrink(),
    this.suffixIconPadding = 0,
    required this.validator,
    this.contentPadding,
    this.labelText,
    this.labelIcon,
    this.hintText,
    this.helperText,
    this.labelStyle,
    this.inputType,
    this.errorText,
    this.hintTextColor = grey2,
    this.contentPaddingRequired = true,
    this.suffixIconTopPadding = 0,
    this.suffixIconBottomPadding = 0,
    this.textInputAction,
    this.maxLength,
    this.focusNode,
    this.borderColor = grey2,
    this.autofocus = false,
    this.onFieldSubmitted,
    this.maxLines = 1,
    this.applyCustomStyle = false,
    this.hintTextStyle,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (labelText != null && showAboveLabel)
          Padding(
            padding: const EdgeInsets.only(bottom: k8),
            child: Row(
              children: [
                Text(
                  '$labelText',
                  style: labelStyle ?? textWith14FontW600(black),
                ),
                if (labelIcon != null) ...[
                  const SizedBox(width: k4),
                  labelIcon!,
                ],
              ],
            ),
          ),
        TextFormField(
          autofocus: autofocus,
          autocorrect: false,
          readOnly: isReadOnly ?? false,
          textInputAction: textInputAction,
          maxLines: obscureText ? 1 : maxLines,
          maxLength: maxLength,
          controller: editingController,
          enabled: isEnable,
          cursorColor: black,
          style: textWith16FontW400(black),
          keyboardType: keyboardType,
          textCapitalization: textCapitalization,
          onSaved: onSaved,
          onChanged: onChange,
          onFieldSubmitted: onFieldSubmitted,
          validator: validator,
          autovalidateMode: autoValidateMode,
          obscureText: obscureText,
          textAlign: TextAlign.start,
          inputFormatters: <TextInputFormatter>[
            if (inputType == "NUMBER")
              FilteringTextInputFormatter.allow(RegExp("[0-9]")),
            if (inputType == "DECIMAL") ...[
              FilteringTextInputFormatter.allow(
                RegExp('^\\d*\\.?\\d{0,${decimalPlaces}}'),
              ),
              TextInputFormatter.withFunction((oldValue, newValue) {
                final text = newValue.text;
                if (text.isEmpty || text == ".") return newValue;
                final value = double.tryParse(text);
                if (value == null || value <= 0) {
                  return oldValue;
                }
                return newValue;
              }),
            ],
            if (inputType == "PASSWORD")
              FilteringTextInputFormatter.deny(RegExp('[ ]')),
          ],
          decoration: InputDecoration(
              helperText: helperText,
              labelText: showAboveLabel ? null : labelText,
              labelStyle: textWith14FontW400(grey2),
              counterText: "",
              floatingLabelBehavior:
                  showAboveLabel ? FloatingLabelBehavior.never : FloatingLabelBehavior.auto,
              hoverColor: Colors.transparent,
              errorStyle: errorStyle ?? textWith12FontW400(errorColor),
              contentPadding: const EdgeInsets.symmetric(
                horizontal: k16,
                vertical: k16,
              ),
              errorMaxLines: 6,
              errorBorder: OutlineInputBorder(
                  borderSide: const BorderSide(color: errorColor),
                  borderRadius: BorderRadius.circular(k12)),
              suffixIcon: suffixIconPadding == 0
                  ? null
                  : Padding(
                      padding: EdgeInsets.only(
                        right: suffixIconPadding,
                        top: suffixIconTopPadding,
                        bottom: suffixIconBottomPadding,
                      ),
                      child: suffixIcon,
                    ),
              prefixIcon: prefixIconPadding == 0
                  ? null
                  : Padding(
                      padding: const EdgeInsets.only(left: k16),
                      child: prefixIcon,
                    ),
              prefixIconConstraints: const BoxConstraints(
                minHeight: 0,
                minWidth: 0,
              ),
              filled: true,
              fillColor: fillColor,
              hintText: hintText,
              hintStyle: hintTextStyle ?? textWith14FontW400(grey1),
              enabledBorder: OutlineInputBorder(
                  borderSide: BorderSide(color: borderColor.withOpacity(0.5), width: 1),
                  borderRadius: BorderRadius.circular(k12)),
              focusedBorder: OutlineInputBorder(
                  borderSide: const BorderSide(color: grey2, width: 1),
                  borderRadius: BorderRadius.circular(k12)),
              disabledBorder: OutlineInputBorder(
                  borderSide: BorderSide(color: borderColor.withOpacity(0.5), width: 1),
                  borderRadius: BorderRadius.circular(k12)),
              border: OutlineInputBorder(
                  borderSide: BorderSide(color: borderColor.withOpacity(0.5), width: 1),
                  borderRadius: BorderRadius.circular(k12)),
              focusedErrorBorder: OutlineInputBorder(
                  borderSide: const BorderSide(color: errorColor, width: 1),
                  borderRadius: BorderRadius.circular(k12))),
        ),
      ],
    );
  }
}
