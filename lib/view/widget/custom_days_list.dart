import 'package:flutter/material.dart';
import 'package:weatherly/core/theme/app_style.dart';

import 'package:weatherly/model/weather_entity.dart';
import 'package:weatherly/view/widget/custom_cached_weather_image.dart';

class CustomDaysList extends StatelessWidget {
  const CustomDaysList({
    super.key,
    required this.weather,
  });
  final WeatherEntity weather;
  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 4),
      decoration: BoxDecoration(
          color: Colors.white, borderRadius: BorderRadius.circular(32)),
      child: ListView.separated(
        shrinkWrap: true,
        itemCount: weather.days!.length - 1,
        separatorBuilder: (BuildContext context, int index) {
          return const Divider();
        },
        itemBuilder: (BuildContext context, int index) {
          return Expanded(
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                CustomCachedWeatherImage(
                  imageUrl: weather.days![index + 1].icon,
                  width: 100,
                  height: 100,
                  fit: BoxFit.cover,
                ),
                Text(
                  '${weather.days![index + 1].avgTemp}°',
                  style: AppStyle.text26BoldBlack,
                ),
                const SizedBox(
                  width: 8,
                ),
                Expanded(
                  child: Column(
                    children: [
                      Text(
                          maxLines: 2,
                          textAlign: TextAlign.center,
                          overflow: TextOverflow.ellipsis,
                          '${weather.days![index + 1].status}',
                          style: AppStyle.text20BoldBlack),
                      Text(
                        '${weather.days![index + 1].date}',
                        style: AppStyle.text14BoldBlack,
                      )
                    ],
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}
