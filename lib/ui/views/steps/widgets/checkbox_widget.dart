import 'package:flutter/material.dart';
import 'package:onboarding_screen/ui/common/app_colors.dart';
import 'package:onboarding_screen/ui/common/app_styles.dart';

class VictimCheckbox extends StatelessWidget {
  final bool isChecked;
  final ValueChanged<bool> onChanged;
  final String? title;
  const VictimCheckbox(
      {super.key,
      required this.isChecked,
      required this.onChanged,
      this.title});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () => onChanged(!isChecked),
      child: Row(
        children: [
          Container(
              width: 24,
              height: 24,
              decoration: BoxDecoration(
                color: isChecked ? kcPrimaryColor : Colors.transparent,
                borderRadius: BorderRadius.circular(6),
                border: Border.all(
                    color: isChecked ? kcPrimaryColor : kcTextFieldBorderColor,
                    width: 2),
              ),
              child: isChecked
                  ? const Icon(
                      Icons.check,
                      size: 16,
                      color: Colors.white,
                    )
                  : null),
          const SizedBox(
            width: 12,
          ),
          Text(
            title ?? "I am a Victim",
            style: bodyText1.copyWith(
                fontSize: 13, fontWeight: FontWeight.w400, color: kcTextColor),
          )
        ],
      ),
    );
  }
}
