import 'package:flutter/material.dart';

import 'app_colors.dart';
import 'app_styles.dart';

class CustomButton extends StatelessWidget {
  const CustomButton({
    super.key,
    required this.onTap,
    required this.label,
    this.height,
    this.width,
    this.borderRadius,
    this.buttonColor,
    this.labelColor,
    this.withBorder = false,
    this.isBusy = false,
  });
  final VoidCallback onTap;
  final String label;
  final double? height;
  final double? width;
  final double? borderRadius;
  final Color? buttonColor;
  final Color? labelColor;
  final bool? withBorder;
  final bool? isBusy;
  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        height: height ?? 40,
        width: width ?? double.infinity,
        decoration: BoxDecoration(
          color: buttonColor ?? kcPrimaryColor,
          borderRadius: BorderRadius.all(
            Radius.circular(borderRadius ?? 8),
          ),
          border: Border.all(
            color: withBorder! ? kcTextFieldBorderColor : Colors.transparent,
          ),
        ),
        child: Center(
          child: isBusy!
              ? CircularProgressIndicator(
                  strokeWidth: 5,
                  color: withBorder! ? kcBlackColor : kcWhiteColor,
                )
              : Text(
                  label,
                  style: bodyText1.copyWith(
                    color: labelColor ?? kcWhiteColor,
                  ),
                ),
        ),
      ),
    );
  }
}
