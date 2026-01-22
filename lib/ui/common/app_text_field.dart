import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:onboarding_screen/ui/common/app_colors.dart';
import 'package:onboarding_screen/ui/common/app_styles.dart';

final circularBorder = OutlineInputBorder(
  borderRadius: BorderRadius.circular(8),
);

class BoxInputField extends StatelessWidget {
  final TextEditingController controller;
  final String placeholder;
  final String? label;
  final Widget? leading;
  final Widget? trailing;
  final bool? focus;
  final bool password;
  final bool withBorder;
  final bool filled;
  final bool readOnly;
  final Color? fillColor;
  final double? radius;
  final FocusNode? focusNode;
  final TextInputType? keyboardType;
  final int? maxLength;
  final int? maxLines;
  final List<TextInputFormatter>? formatters;
  final TextAlign inputAlignment;
  final Widget? optionalWidget;

  final void Function()? trailingTapped;
  final void Function()? onTap;
  final Function(String value)? onChanged;
  final Function(String value)? validator;

  const BoxInputField({
    Key? key,
    required this.controller,
    this.placeholder = '',
    this.label,
    this.leading,
    this.trailing,
    this.trailingTapped,
    this.onTap,
    this.validator,
    this.focus = false,
    this.password = false,
    this.withBorder = false,
    this.filled = false,
    this.readOnly = false,
    this.onChanged,
    this.fillColor,
    this.radius,
    this.focusNode,
    this.keyboardType,
    this.maxLength,
    this.maxLines,
    this.formatters,
    this.inputAlignment = TextAlign.start,
    this.optionalWidget,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    InputDecoration inputDecoration = InputDecoration(
      hintText: placeholder,
      counterText: '',
      contentPadding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
      prefixIcon: leading,
      focusColor: kcPrimaryColor,
      filled: filled,
      hintStyle: const TextStyle(
        fontSize: 14,
        fontWeight: FontWeight.w400,
        color: kcPlaceholderColor,
      ),
      fillColor: filled ? fillColor : Colors.transparent,
      suffixIcon: trailing != null
          ? GestureDetector(
              onTap: trailingTapped,
              child: trailing,
            )
          : null,
      border: circularBorder.copyWith(
        borderSide: BorderSide(
            color: withBorder ? kcTextFieldBorderColor : Colors.transparent),
        borderRadius: BorderRadius.all(
          Radius.circular(radius ?? 10.0),
        ),
      ),
      enabledBorder: circularBorder.copyWith(
        borderSide: BorderSide(
            color: withBorder ? kcTextFieldBorderColor : Colors.transparent),
        borderRadius: BorderRadius.all(
          Radius.circular(radius ?? 10.0),
        ),
      ),
      errorBorder: circularBorder.copyWith(
        borderSide: const BorderSide(color: kcRedColor),
        borderRadius: BorderRadius.all(
          Radius.circular(radius ?? 10.0),
        ),
      ),
      focusedBorder: circularBorder.copyWith(
        borderSide: BorderSide(
          color: withBorder ? kcTextFieldBorderColor : Colors.transparent,
        ),
        borderRadius: BorderRadius.all(
          Radius.circular(radius ?? 10.0),
        ),
      ),
    );

    return TextFormField(
      controller: controller,
      style: bodyText1.copyWith(
          color: kcBlackColor, fontWeight: FontWeight.w400, fontSize: 14),
      onTap: onTap,
      cursorColor: kcPrimaryColor,
      showCursor: true,
      inputFormatters: formatters,
      obscureText: password,
      focusNode: focusNode,
      keyboardType: keyboardType,
      readOnly: readOnly,
      autofocus: focus!,
      maxLength: maxLength,
      maxLines: maxLines,
      validator: (value) => validator != null ? validator!(value!) : null,
      textAlign: inputAlignment,
      onChanged: (value) {
        if (onChanged != null) {
          onChanged!(value);
        }
      },
      decoration: inputDecoration,
    );
  }
}
