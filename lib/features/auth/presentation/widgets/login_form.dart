import 'package:alex_task/core/custom_widgets/app_text_field.dart';
import 'package:alex_task/core/custom_widgets/primary_button.dart';
import 'package:alex_task/core/resources/app_icon.dart';
import 'package:alex_task/features/auth/presentation/cubit/auth_cubit.dart';
import 'package:alex_task/utils/app_validator.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class LoginForm extends StatefulWidget {
  const LoginForm({super.key});

  @override
  State<LoginForm> createState() => _LoginFormState();
}

class _LoginFormState extends State<LoginForm> {
  final _formKey = GlobalKey<FormState>();
  final TextEditingController emailController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();

  @override
  void dispose() {
    emailController.dispose();
    passwordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Form(
      key: _formKey,
      child: Column(
        children: [
          AppTextField(
            controller: emailController,
            hintText: 'Username',
            icon: Icons.person,
            validator: AppValidator.validateText,
          ),
          SizedBox(height: 24),
          AppTextField(
            controller: passwordController,
            hintText: 'Password',
            icon: Icons.lock,
            validator: AppValidator.validatePassword,
            isPassword: true,
          ),
          SizedBox(height: 50),
          PrimaryButton(
            onPressed: () {
              if (_formKey.currentState!.validate()) {
                context.read<AuthCubit>().login(
                  emailController.text,
                  passwordController.text,
                );
              }
            },
            text: 'Login',
          ),
        ],
      ),
    );
  }
}
