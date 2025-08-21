import 'package:alex_task/core/resources/app_color.dart';
import 'package:alex_task/core/resources/app_router.dart';
import 'package:flutter/material.dart';

class AlexApp extends StatelessWidget {
  const AlexApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        scaffoldBackgroundColor: AppColor.primary,
        fontFamily: 'Montserrat',
      ),
      initialRoute: RoutePaths.splash,
      onGenerateRoute: AppRouter.onGenerateRoute,
    );
  }
}
