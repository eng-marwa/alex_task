import 'package:alex_task/core/di/module.dart';
import 'package:alex_task/core/resources/app_router.dart';
import 'package:alex_task/core/resources/app_text_styles.dart';
import 'package:alex_task/features/auth/data/datasource/auth_service.dart';
import 'package:alex_task/features/auth/data/datasource/remote_data_source.dart';
import 'package:alex_task/features/auth/domain/repository/auth_repository.dart';
import 'package:alex_task/features/auth/domain/use_cases/login_use_case.dart';
import 'package:alex_task/features/auth/presentation/cubit/auth_cubit.dart';
import 'package:alex_task/features/auth/presentation/cubit/auth_state.dart';
import 'package:alex_task/features/auth/presentation/widgets/login_form.dart';
import 'package:alex_task/utils/enums/snackbar_types.dart';
import 'package:alex_task/utils/extensions/context_extension.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class LoginPage extends StatelessWidget {
  const LoginPage({super.key});

  @override
  Widget build(BuildContext context) {
    double width = MediaQuery.of(context).size.width / 2;
    return BlocProvider<AuthCubit>(
      create: (context) => getIt<AuthCubit>(),
      child: Scaffold(
        body: Padding(
          padding: EdgeInsets.symmetric(horizontal: 30, vertical: 30),
          child: Column(
            children: [
              SizedBox(
                width: width,
                child: Text(
                  'Welcome Back!',
                  style: AppTextStyles.blackColorBold30,
                ),
              ),
              SizedBox(height: 36),
              LoginForm(),
              SizedBox(height: 24),
              BlocConsumer<AuthCubit, AuthState>(
                buildWhen: (previous, current) => current is Loading,
                builder: (context, state) {
                  if (state is Loading) {
                    return Center(child: CircularProgressIndicator());
                  } else {
                    return SizedBox.shrink();
                  }
                },
                listenWhen: (previous, current) =>
                    current is Authenticated || current is Error,
                listener: (context, state) {
                  if (state is Authenticated) {
                    context.navigateReplacement(RoutePaths.home);
                  } else if (state is Error) {
                    context.showSnackBar(
                      state.message,
                      type: SnackBarType.error,
                    );
                  }
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}
