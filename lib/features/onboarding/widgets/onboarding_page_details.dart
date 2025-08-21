import 'package:alex_task/core/resources/app_icon.dart';
import 'package:alex_task/core/resources/app_text_styles.dart';
import 'package:alex_task/core/ui_constants/app_ui_constants.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

class OnboardingPageDetails extends StatelessWidget {
  const OnboardingPageDetails({super.key, required this.pageIndex});

  final int pageIndex;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        SvgPicture.asset(AppUiConstants.onboardingList[pageIndex].imagePath),
        SizedBox(height: 30),
        Text(
          AppUiConstants.onboardingList[pageIndex].title,
          style: AppTextStyles.blackColorExtraBold24,
        ),
        SizedBox(height: 10),
        Text(
          AppUiConstants.onboardingList[pageIndex].description,
          style: AppTextStyles.greyA8SemiBold14,
          textAlign: TextAlign.center,
        ),
      ],
    );
  }
}
