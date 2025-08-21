import 'package:alex_task/core/resources/app_color.dart';
import 'package:alex_task/core/resources/app_text_styles.dart';
import 'package:alex_task/utils/app_validator.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

class AppTextField extends StatefulWidget {
  const AppTextField({
    super.key,
    required this.hintText,
    required this.icon,
    required this.controller,
    this.validator,
    this.isPassword = false,
  });

  final String hintText;
  final IconData icon;
  final TextEditingController controller;
  final String? Function(String?)? validator;
  final bool isPassword;

  @override
  State<AppTextField> createState() => _AppTextFieldState();
}

class _AppTextFieldState extends State<AppTextField> {
  bool isVisible = false;

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      obscureText: isVisible,
      controller: widget.controller,
      validator: widget.validator ?? AppValidator.validateText,
      decoration: InputDecoration(
        hintText: widget.hintText,
        hintStyle: AppTextStyles.grey67ColorMedium12,
        prefixIcon: Icon(widget.icon,),
        suffixIcon: widget.isPassword
            ? IconButton(
                onPressed: () {
                  setState(() {
                    isVisible = !isVisible;
                  });
                },
                icon: isVisible
                    ? Icon(Icons.visibility_off)
                    : Icon(Icons.visibility),
              )
            : null,
        filled: true,
        fillColor: AppColor.whiteF3Color,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10),
          borderSide: BorderSide(color: AppColor.greyA8Color),
        ),
      ),
    );
  }
}
