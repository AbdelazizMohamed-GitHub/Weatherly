import 'package:flutter/material.dart';
import 'package:weatherly/core/theme/app_color.dart';
import 'package:weatherly/core/theme/app_style.dart';

class CustomSplashButton extends StatelessWidget {
  const CustomSplashButton({
    super.key,
    required this.onPressed,
  });
  final void Function()? onPressed;
  @override
  Widget build(BuildContext context) {
    return MaterialButton(
      shape: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
      onPressed: onPressed,
      color: ApprimaryColor.primaryColor,
      textColor: Colors.white,
      minWidth: 200,
      height: 50,
      child:  Text(
        'ابدء التطبيق',
        style: AppStyle.text18RegularBlack,
      ),
    );
  }
}
