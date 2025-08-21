import 'package:alex_task/core/resources/app_text_styles.dart';
import 'package:alex_task/utils/enums/snackbar_types.dart';
import 'package:alex_task/utils/extensions/snackbar_type_extension.dart';
import 'package:flutter/material.dart';

extension ContextExtension on BuildContext {
  void showSnackBar(String message, {SnackBarType? type = SnackBarType.info}) {
    ScaffoldMessenger.of(this).showSnackBar(
      SnackBar(
        backgroundColor: type?.color,
        content: Text(
          message,
          style: AppTextStyles.greyA0Regular12.copyWith(color: type?.textColor),
        ),
        duration: const Duration(seconds: 2),
      ),
    );
  }

  void navigateReplacement(String page) {
    Navigator.pushReplacementNamed(this, page);
  }

  void navigate(String page) {
    Navigator.pushNamed(this, page);
  }
}
