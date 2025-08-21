import 'package:alex_task/core/resources/app_color.dart';
import 'package:alex_task/core/resources/app_text_styles.dart';
import 'package:alex_task/core/ui_constants/app_ui_constants.dart';
import 'package:flutter/material.dart';

class OnboardingPageFooter extends StatelessWidget {
  const OnboardingPageFooter({
    super.key,
    required this.pageIndex,
    required this.onNextPressed,
    required this.onPrevPressed,
  });

  final int pageIndex;
  final VoidCallback onNextPressed;
  final VoidCallback onPrevPressed;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Visibility(
          visible: pageIndex != 0,
          maintainSize: true,
          maintainAnimation: true,
          maintainState: true,
          child: TextButton(
            onPressed: onPrevPressed,
            child: Text('Prev', style: AppTextStyles.greyC4SemiBold18),
          ),
        ),
        SizedBox(
          width: 80,
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: List.generate(
              AppUiConstants.onboardingList.length,
              (index) => AnimatedContainer(
                duration: Duration(seconds: 1),
                height: 10,
                width: pageIndex == index ? 40 : 10,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(40),
                  color: pageIndex == index
                      ? AppColor.navy17Color
                      : AppColor.navy17ColorWithOpacity,
                ),
              ),
            ),
          ),
        ),
        TextButton(
          onPressed: onNextPressed,
          child: Text(
            pageIndex < AppUiConstants.onboardingList.length - 1
                ? 'Next'
                : 'Get Started',
            style: AppTextStyles.pinkSemiBold18,
          ),
        ),
      ],
    );
  }
}
