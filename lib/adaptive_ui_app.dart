import 'package:flutter/material.dart';
import 'package:flutter_adaptiveui/screens/home_screen.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class AdaptiveUiApp extends StatelessWidget {
  const AdaptiveUiApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ScreenUtilInit(
      designSize: const Size(360, 690),
      minTextAdapt: true,
      splitScreenMode: true,
      builder: (_, child) {
        return const MaterialApp(
          debugShowCheckedModeBanner: false,
          home: HomeScreen(),
        );
      },
    );
  }
}
