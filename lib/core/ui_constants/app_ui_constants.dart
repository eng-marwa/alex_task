import 'package:alex_task/core/resources/app_icon.dart';
import 'package:alex_task/features/onboarding/ui_model/onboarding_ui_model.dart';

class AppUiConstants {
  AppUiConstants._();

  static final List<OnboardingUiModel> onboardingList = [
    OnboardingUiModel(
      title: 'Choose Products',
      description:
          'Amet minim mollit non deserunt ullamco est sit aliqua dolor do amet sint. Velit officia consequat duis enim velit mollit.',
      imagePath: AppIcon.onboarding1,
    ),
    OnboardingUiModel(
      title: 'Make Payment',
      description:
          'Amet minim mollit non deserunt ullamco est sit aliqua dolor do amet sint. Velit officia consequat duis enim velit mollit.',
      imagePath: AppIcon.onboarding2,
    ),
    OnboardingUiModel(
      title: 'Get Your Order',
      description:
          'Amet minim mollit non deserunt ullamco est sit aliqua dolor do amet sint. Velit officia consequat duis enim velit mollit.',
      imagePath: AppIcon.onboarding3,
    ),
  ];
}
