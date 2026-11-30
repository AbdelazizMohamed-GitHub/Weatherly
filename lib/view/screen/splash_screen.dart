import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:weatherly/core/service/app_setting_servise.dart';
import 'package:weatherly/core/service/setuplocator.dart';
import 'package:weatherly/core/theme/app_color.dart';

import 'package:weatherly/core/utils/app_image.dart';
import 'package:weatherly/view/screen/home_screen.dart';
import 'package:weatherly/view/widget/custom_splash_button.dart';

class SplashScreen extends StatelessWidget {
  const SplashScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Container(
        decoration: const BoxDecoration(),
        child: Center(
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 20.0),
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
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                // Weather Icon - Replace with an asset image if you have one
                SvgPicture.asset(
                  fit: BoxFit.cover,
                  AppImage.weatherIcon,
                  height: 300,
                  width: 300,
                ),
                const SizedBox(height: 30),
                // App Title
                const Text(
                  'طقسي',
                  style: TextStyle(
                    fontSize: 36.0,
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 10),
                // Tagline
                const Text(
                  'موقع الطقس الخاص بك',
                  style: TextStyle(
                    fontSize: 18.0,
                    color: Colors.white60,
                  ),
                ),
                const SizedBox(height: 50),
                CustomSplashButton(
                  onPressed: () async {
                    await getIt<AppSettingsService>().setFirstTimeCompleted();
                    Navigator.pushReplacement(
                      // ignore: use_build_context_synchronously
                      context,
                      MaterialPageRoute(builder: (context) {
                        return const HomeScreen();
                      }),
                    );
                  },
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
