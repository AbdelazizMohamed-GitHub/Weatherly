import 'package:flutter/material.dart';
import 'package:weatherly/core/theme/app_style.dart';

import 'package:weatherly/model/weather_entity.dart';
import 'package:weatherly/view/widget/custom_back_button.dart';

class CustomDaysHeader extends StatelessWidget {
  const CustomDaysHeader({
    super.key,
    required this.weather,
  });
  final WeatherEntity weather;
  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.start,
      children: [
        const CustomBackButton(),
        const Spacer(flex: 1),
        Column(
          children: [
            Text('${weather.cityName}',
                style: AppStyle.text20BoldWhite),
            Text(
              '${weather.days?[0].date}',
              style: AppStyle.text14BoldWhite,
            ),
          ],
        ),
        const Spacer(flex: 1),
      ],
    );
  }
}
