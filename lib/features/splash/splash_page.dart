import 'dart:async';

import 'package:alex_task/core/resources/app_icon.dart';
import 'package:alex_task/core/resources/app_router.dart';
import 'package:alex_task/utils/extensions/context_extension.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

class SplashPage extends StatefulWidget {
  const SplashPage({super.key});

  @override
  State<SplashPage> createState() => _SplashPageState();
}

class _SplashPageState extends State<SplashPage> {
  @override
  void initState() {
    navigateToScreen();
    super.initState();
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(child: SvgPicture.asset(AppIcon.logo)),
    );
  }

  void navigateToScreen() {
    Timer(Duration(seconds: 2),() {
      //TODO: Navigate to Onboarding Page or Home Page or Login Page
      context.navigateReplacement(RoutePaths.onboarding);
    },);
  }
}
