import 'package:flutter/material.dart';
import 'package:flutter_screenutil_plus/flutter_screenutil_plus.dart';
import 'package:newelgandy/core/datasource/local_data/preferences_manger.dart';
import 'package:newelgandy/core/theme/light_mode.dart';
import 'package:newelgandy/features/splash/splash_screen.dart';


void main() async {
  WidgetsFlutterBinding.ensureInitialized();
   ScreenUtilPlus.ensureScreenSize;
  await PreferencesManger().init();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ScreenUtilPlusInit(
      designSize: Size(375,832),
      minTextAdapt: true,
      builder: (context, child) {
        return MaterialApp(
          debugShowCheckedModeBanner: false,
          title: 'Flutter Demo',
          theme: lightMode,
          home: SplashScreen(),
        );
      },
    );
  }
}
