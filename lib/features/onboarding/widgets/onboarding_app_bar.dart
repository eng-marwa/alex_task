import 'package:alex_task/core/resources/app_router.dart';
import 'package:alex_task/core/resources/app_text_styles.dart';
import 'package:alex_task/core/ui_constants/app_ui_constants.dart';
import 'package:alex_task/features/home/presentation/home_page.dart';
import 'package:alex_task/utils/extensions/context_extension.dart';
import 'package:flutter/material.dart';

class OnboardingAppBar extends StatelessWidget {
  const OnboardingAppBar({super.key, required this.PageIndex});

  final int PageIndex;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text.rich(
          TextSpan(
            text: '${PageIndex + 1}',
            style: AppTextStyles.blackColorSemiBold18,
            children: [
              TextSpan(
                text: '/${AppUiConstants.onboardingList.length}',
                style: AppTextStyles.greyA0SemiBold18,
              ),
            ],
          ),
        ),
        TextButton(
          onPressed: () =>context.navigateReplacement(RoutePaths.login),
          child: Text('Skip', style: AppTextStyles.blackColorSemiBold18),
        ),
      ],
    );
  }
}
