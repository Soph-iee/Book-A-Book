import 'package:book_a_book/src/core/theme/app_theme.dart';
import 'package:book_a_book/src/core/widgets/app_text_field.dart';
import 'package:book_a_book/src/features/auth/presentation/auth_validators.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class LoginFields extends StatelessWidget {
  const LoginFields({
    required this.emailController,
    required this.passwordController,
    required this.onSubmit,
    super.key,
  });

  final TextEditingController emailController;
  final TextEditingController passwordController;
  final VoidCallback onSubmit;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        AppTextField(
          controller: emailController,
          label: 'Email',
          hint: 'you@example.com',
          keyboardType: TextInputType.emailAddress,
          textInputAction: TextInputAction.next,
          autofillHints: const [AutofillHints.email],
          validator: AuthValidators.email,
        ),
        Insets.sm.verticalSpace,
        AppTextField(
          controller: passwordController,
          label: 'Password',
          obscureText: true,
          textInputAction: TextInputAction.done,
          autofillHints: const [AutofillHints.password],
          validator: AuthValidators.password,
          onSubmitted: (_) => onSubmit(),
        ),
      ],
    );
  }
}
