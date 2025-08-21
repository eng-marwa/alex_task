import 'package:alex_task/core/resources/app_color.dart';
import 'package:flutter/material.dart';

class AppButtonStyle {
  static ButtonStyle primaryButtonStyle = ElevatedButton.styleFrom(
    backgroundColor: AppColor.pink83Color,
    fixedSize: Size(325, 55),minimumSize: Size(325, 55),
    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
  );
}
