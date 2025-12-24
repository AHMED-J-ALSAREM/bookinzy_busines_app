import 'package:animated_splash_screen/animated_splash_screen.dart';
import 'package:bookinzy/config/app_config.dart';
import 'package:bookinzy/main.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class SplashScreen extends StatelessWidget {
  const SplashScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // Get platform brightness directly from system
    final isDarkMode =
        WidgetsBinding.instance.platformDispatcher.platformBrightness ==
            Brightness.dark;

    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData.light().copyWith(
        primaryColor: primaryColor,
        scaffoldBackgroundColor: evenLightPurple,
        colorScheme: ColorScheme.fromSeed(seedColor: primaryColor),
      ),
      home: AnimatedSplashScreen(
        duration: 3000,
        disableNavigation: true,
        splash: Image.asset(isDarkMode
            ? "assets/images/logo.webp"
            : "assets/images/logo2.webp"),
        nextScreen: OnBoarding2(),
        splashTransition: SplashTransition.fadeTransition,
        backgroundColor: evenLightPurple,
      ),
    );
  }
}
