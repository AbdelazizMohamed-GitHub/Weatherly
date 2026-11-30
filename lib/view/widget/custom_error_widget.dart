import 'package:flutter/material.dart';
import 'package:weatherly/core/theme/app_style.dart';

class CustomError extends StatelessWidget {
  const CustomError({super.key, required this.onPressed, required this.text});
  final void Function() onPressed;
  final String text;
  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Center(
              child: Padding(
            padding: const EdgeInsets.all(8.0),
            child: Text(
              textAlign: TextAlign.center,
              text,
              style: AppStyle.text16BoldBlack,
            ),
          )),
          TextButton(
              onPressed: onPressed,
              child: const Text(
                'ءاعادة المحاولة',
                style: TextStyle(fontSize: 16),
              ))
        ],
      ),
    );
  }
}
