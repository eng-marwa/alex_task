import 'package:alex_task/core/resources/app_router.dart';
import 'package:alex_task/core/ui_constants/app_ui_constants.dart';
import 'package:alex_task/features/onboarding/widgets/onboarding_app_bar.dart';
import 'package:alex_task/features/onboarding/widgets/onboarding_page_details.dart';
import 'package:alex_task/features/onboarding/widgets/onboarding_page_footer.dart';
import 'package:alex_task/utils/extensions/context_extension.dart';
import 'package:flutter/material.dart';

class OnboardingPage extends StatefulWidget {
  const OnboardingPage({super.key});

  @override
  State<OnboardingPage> createState() => _OnboardingPageState();
}

class _OnboardingPageState extends State<OnboardingPage> {
  int pageIndex = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(20.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              OnboardingAppBar(PageIndex: pageIndex),
              OnboardingPageDetails(pageIndex: pageIndex),
              OnboardingPageFooter(
                pageIndex: pageIndex,
                onNextPressed: () {
                  setState(() {
                    pageIndex++;
                  });
                  if (pageIndex == AppUiConstants.onboardingList.length - 1) {
                    context.navigateReplacement(RoutePaths.home);
                  }
                },
                onPrevPressed: () {
                  setState(() {
                    pageIndex--;
                  });
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}
