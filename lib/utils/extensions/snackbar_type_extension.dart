import 'package:alex_task/core/resources/app_color.dart';
import 'package:alex_task/utils/enums/snackbar_types.dart';
import 'package:flutter/material.dart';

extension SnackbarTypeExtension on SnackBarType {
  Color get color {
    switch (this) {
      case SnackBarType.success:
        return AppColor.green4CColor; // Green
      case SnackBarType.error:
        return AppColor.redC1Color; // Red
      case SnackBarType.warning:
        return AppColor.orangeEFColor; // Yellow
      case SnackBarType.info:
        return AppColor.blue25Color; // Default color if none match
    }
  }
  Color get textColor {
    switch (this) {
      case SnackBarType.success:
        return AppColor.whiteColor; // Green
      case SnackBarType.error:
        return AppColor.whiteColor; // Red
      case SnackBarType.warning:
        return AppColor.blackColor; // Yellow
      case SnackBarType.info:
        return AppColor.whiteColor; // Default color if none match
    }
  }
}
