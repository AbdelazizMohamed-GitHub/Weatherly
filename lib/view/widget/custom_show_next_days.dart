import 'package:flutter/material.dart';
import 'package:weatherly/core/theme/app_style.dart';

import 'package:weatherly/model/weather_entity.dart';
import 'package:weatherly/view/screen/days_screen.dart';

class CustomShowNextDays extends StatelessWidget {
  const CustomShowNextDays({
    super.key,
    required this.weather,
  });
  final WeatherEntity weather;
  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        const Spacer(),
        GestureDetector(
          onTap: () {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => DaysScreen(
                  weather: weather,
                ),
              ),
            );
          },
          child:  Row(
            children: [
              Text(
                'عرض الايام المتاحة',
                style:AppStyle.text16BoldBlack,
              ),
              SizedBox(
                width: 5,
              ),
              Icon(
                Icons.arrow_forward_ios,
              ),
            ],
          ),
        )
      ],
    );
  }
}
