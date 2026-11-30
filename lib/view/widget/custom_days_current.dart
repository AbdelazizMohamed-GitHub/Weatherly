import 'package:flutter/material.dart';
import 'package:weatherly/core/theme/app_color.dart';
import 'package:weatherly/core/theme/app_style.dart';

import 'package:weatherly/model/weather_entity.dart';
import 'package:weatherly/view/widget/custom_cached_weather_image.dart';

class CustomDaysCurrentDay extends StatelessWidget {
  const CustomDaysCurrentDay({
    super.key,
    required this.weather,
  });
  final WeatherEntity weather;
  @override
  Widget build(BuildContext context) {
    return Container(
      height: 150.0,
      decoration: BoxDecoration(
        gradient: const LinearGradient(colors: [
          ApprimaryColor.secoundryColor,
          ApprimaryColor.primaryColor
        ], begin: Alignment.topLeft, end: Alignment.bottomCenter),
        borderRadius: BorderRadius.circular(32),
        border: Border.all(color: Colors.white, width: 2),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          CustomCachedWeatherImage(
            imageUrl: weather.days![0].icon,
            height: 150,
            width: 100,
            fit: BoxFit.cover,
          ),
          Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                '${weather.days![0].avgTemp}°C',
                style:AppStyle.text26BoldWhite
              ),
              Text(
                '${weather.days![0].status}',
                style: AppStyle.text20BoldWhite,
              )
            ],
          )
        ],
      ),
    );
  }
}
