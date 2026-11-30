import 'package:flutter/material.dart';

import 'package:weatherly/core/theme/app_color.dart';
import 'package:weatherly/model/weather_entity.dart';
import 'package:weatherly/view/widget/custom_days_current.dart';
import 'package:weatherly/view/widget/custom_days_header.dart';
import 'package:weatherly/view/widget/custom_days_list.dart';

class DaysScreen extends StatelessWidget {
  const DaysScreen({
    super.key,
    required this.weather,
  });
  final WeatherEntity weather;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        width: double.infinity,
        height: double.infinity,
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [
              ApprimaryColor.secoundryColor,
              ApprimaryColor.primaryColor,
            ],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ),
        ),
        child: SafeArea(
          child: LayoutBuilder(
            builder: (context, constraints) {
              return SingleChildScrollView(
                physics: const BouncingScrollPhysics(),
                padding: const EdgeInsets.symmetric(
                  horizontal: 20.0,
                  vertical: 20.0,
                ),
                child: ConstrainedBox(
                  constraints: BoxConstraints(
                    minHeight: constraints.maxHeight - 40.0,
                  ),
                  child: Column(
                    children: [
                      CustomDaysHeader(weather: weather),
                      const SizedBox(height: 20.0),
                      CustomDaysCurrentDay(weather: weather),
                      const SizedBox(height: 20.0),
                      CustomDaysList(weather: weather),
                    ],
                  ),
                ),
              );
            },
          ),
        ),
      ),
    );
  }
}