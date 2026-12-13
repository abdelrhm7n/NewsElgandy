import 'package:flutter/material.dart';
import 'package:newelgandy/core/datasource/local_data/preferences_manger.dart';
import 'package:newelgandy/features/auth/login_screen.dart';
import 'package:newelgandy/features/navigation/navigation_screen.dart';
import 'package:newelgandy/features/onboarding/onboarding_screen.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    _navigationAfterSplash();
  }

  void _navigationAfterSplash() async {
    await Future.delayed(Duration(seconds: 1));
    final bool onboardingCompleted =
        PreferencesManger().getBool('onboardingCompleted') ?? false;
    final bool isLoggedIn =
        PreferencesManger().getBool('is_logged_in') ?? false;
    if (!mounted) return;

    if (!onboardingCompleted) {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (context) => OnboardingScreen()),
      );
    } else if (!isLoggedIn) {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (context) => LoginScreen()),
      );
    } else {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (context) => NavigationScreen()),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SizedBox(
        width: double.infinity,
        child: Image.asset(
          'assets/images/splash.png',
          fit: BoxFit.cover,
          cacheWidth: 1080,
          cacheHeight: 2396,
        ),
      ),
    );
  }
}
