import 'package:flutter/material.dart';
import 'package:weatherly/core/theme/app_style.dart';

import 'package:weatherly/model/weather_entity.dart';
import 'package:weatherly/view/widget/custom_back_button.dart';
import 'package:weatherly/view/screen/search_screen.dart';

class CustomHeader extends StatelessWidget {
  const CustomHeader({
    super.key,
    required this.weather,
    required this.isHome,
  });
  final WeatherEntity weather;
  final bool isHome;
  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        isHome
            ? const Spacer(flex: 1)
            : const Padding(
                padding: EdgeInsets.only(left: 10.0),
                child: CustomBackButton(
                  color: Colors.black,
                  size: 24,
                ),
              ),
        const Spacer(
          flex: 2,
        ),
        Column(
          children: [
            Text(
              '${weather.cityName}',
              style: AppStyle.text18RegularBlack,
              overflow: TextOverflow.ellipsis,
            ),
            Text('${weather.avgTemp} °C', style: AppStyle.text18RegularBlack),
          ],
        ),
        const Spacer(
          flex: 2,
        ),
        isHome
            ? IconButton(
                padding: EdgeInsets.zero,
                icon: const Icon(Icons.search),
                onPressed: () {
                  Navigator.of(context).push(
                    MaterialPageRoute(
                      builder: (context) => const SearchScreen(),
                    ),
                  );
                },
              )
            : const Spacer(
                flex: 1,
              ),
        const SizedBox(width: 10),
      ],
    );
  }
}
