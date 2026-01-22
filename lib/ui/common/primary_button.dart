

import 'package:flutter/material.dart';

class PrimaryButton extends StatelessWidget {
  const PrimaryButton(
      {super.key,
      this.text,
      this.onTap,
      this.child,
      this.textColor = Colors.white,
      this.borderRadius = 30,
      this.color,
      this.borderColor,
      this.height,
      this.isDisabled = false,
      this.isLoading = false})
      : assert(text != null || child != null);

  final String? text;
  final Widget? child;
  final Function? onTap;
  final Color? color;
  final Color? textColor;
  final bool isLoading;
  final double borderRadius;
  final double? height;
  final Color? borderColor;
  final bool isDisabled;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () {
        if (isDisabled) {
          return;
        }

        if (onTap != null && !isLoading) {
          onTap!();
        }
      },
      child: Material(
        borderRadius: BorderRadius.circular(borderRadius),
        color: Colors.transparent,
        child: Container(
          height: height ?? 48,
          decoration: BoxDecoration(
            color: isDisabled ? Colors.grey : color ?? Colors.green,
            borderRadius: BorderRadius.circular(borderRadius),
            border: borderColor != null
                ? Border.all(color: borderColor!, width: 1)
                : null,
          ),
          child: Center(
            child: child ??
                Text(
                  text!,
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                    color: textColor,
                  ),
                ),
          ),
        ),
      ),
    );
  }
}
