import 'package:flutter/material.dart';
import 'package:onboarding_screen/app/app.locator.dart';
import 'package:onboarding_screen/ui/common/app_colors.dart';
import 'package:onboarding_screen/ui/common/app_styles.dart';
import 'package:stacked_services/stacked_services.dart';

AppBar buildAppBar(
    {String? title,
    List<Widget>? actions,
    Color? color,
    Color? iconColor,
    Color? titleColor,
    bool? centerTitle,
    PreferredSizeWidget? bottom}) {
  return AppBar(
    elevation: 0,
    backgroundColor: color ?? kcWhiteColor,
    centerTitle: centerTitle ?? false,
    leading: IconButton(
        onPressed: () => locator<NavigationService>().back(result: true),
        icon: Icon(
          Icons.adaptive.arrow_back,
          color: iconColor ?? kcBlackColor,
        )),
    title: Text(
      title ?? '',
      style: bodyText1.copyWith(
        fontSize: 20,
        fontWeight: FontWeight.w600,
        color: titleColor ?? kcBlackColor,
      ),
    ),
    actions: actions,
    bottom: bottom,
  );
}
