import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:weatherly/core/theme/app_style.dart';

class CustomDegreeItem extends StatelessWidget {
  const CustomDegreeItem({
    super.key,
    required this.image,
    required this.number,
    required this.title,
  });
  final String image, number, title;
  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        SvgPicture.asset(
          image,
          width: 30,
          height: 30,
          fit: BoxFit.cover,
        ),
        const SizedBox(
          height: 2,
        ),
        Text(
          number,
          style: AppStyle.text16BoldBlack,
        ),
        Text(
          title,
          style: AppStyle.text14RegularBlack,
        )
      ],
    );
  }
}
