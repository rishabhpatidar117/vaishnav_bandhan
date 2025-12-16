import 'package:flutter/material.dart';

import 'package:vaishnav_bandhan/core/utils/colors.dart';
import 'package:vaishnav_bandhan/core/utils/routes/my_app_route.dart';

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      debugShowCheckedModeBanner: false,
      title: 'Vaishnav Bandhan',
      theme: ThemeData(
        appBarTheme: AppBarTheme(
          foregroundColor: AppColors.white,
          iconTheme: IconThemeData(color: AppColors.white),
        ),
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.red),
        useMaterial3: true,
      ),
      routerConfig: AppRoute.router,
    );
  }
}
