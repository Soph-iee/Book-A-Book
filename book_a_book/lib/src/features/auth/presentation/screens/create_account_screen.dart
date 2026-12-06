import 'package:book_a_book/src/core/widgets/app_text_field.dart';
import 'package:book_a_book/src/features/auth/presentation/auth_validators.dart';
import 'package:book_a_book/src/features/auth/presentation/view_models/auth_view_model.dart';
import 'package:book_a_book/src/features/auth/presentation/widgets/login_fields.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/errors/failure.dart';
import '../../../../core/router/router_enum.dart';
import '../../../../core/supabase/supabase_providers.dart';
import '../../../../core/theme/app_text_style.dart';
import '../../../../core/theme/app_theme.dart';
import '../../../../core/theme/color.dart';
import '../../../../core/widgets/buttons.dart';
import '../widgets/check_your_inbox.dart';

class CreateAccountScreen extends ConsumerStatefulWidget {
  const CreateAccountScreen({super.key, this.isLogin = false});

  final bool isLogin;

  @override
  ConsumerState<CreateAccountScreen> createState() =>
      _CreateAccountScreenState();
}

class _CreateAccountScreenState extends ConsumerState<CreateAccountScreen> {
  final formKey = GlobalKey<FormState>();
  final _emailController = TextEditingController();
  final _nameController = TextEditingController();
  final _passwordController = TextEditingController();
  final _confirmPasswordController = TextEditingController();
  late bool _isLogin;
  bool _signUpSucceeded = false;

  @override
  void initState() {
    super.initState();
    _isLogin = widget.isLogin;
  }

  Future<void> _submit() async {
    if (!(formKey.currentState?.validate() ?? false)) return;

    final isLogin = _isLogin;
    final email = _emailController.text.trim();
    final password = _passwordController.text;
    final authViewModel = ref.read(authViewModelProvider.notifier);

    if (isLogin) {
      await authViewModel.signIn(email: email, password: password);
    } else {
      await authViewModel.signUp(
        email: email,
        password: password,
        name: _nameController.text.trim(),
      );
    }

    if (!mounted || ref.read(authViewModelProvider).hasError) return;

    if (isLogin || ref.read(currentSessionProvider) != null) {
      context.go(AppRoute.home.path);
      if (!isLogin) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Account successfully created')),
        );
      }
      return;
    }

    setState(() => _signUpSucceeded = true);
  }

  @override
  void dispose() {
    _emailController.dispose();
    _nameController.dispose();
    _passwordController.dispose();
    _confirmPasswordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final authState = ref.watch(authViewModelProvider);
    final hasSession = ref.watch(currentSessionProvider) != null;

    ref.listen(authViewModelProvider, (_, next) {
      next.whenOrNull(
        error: (error, _) => ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(_messageFor(error))),
        ),
      );
    });
    ref.listen(currentSessionProvider, (previous, next) {
      if (previous == null && next != null && _signUpSucceeded) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Account successfully created')),
        );
      }
    });

    if (_signUpSucceeded && !hasSession) {
      return CheckYourInbox(
        email: _emailController.text.trim(),
        onBackToSignIn: () => context.go(AppRoute.signIn.path),
        onEditEmail: () {
          setState(() {
            _signUpSucceeded = false;
            _isLogin = false;
          });
        },
      );
    }

    return Scaffold(
      backgroundColor: AppColors.surface,
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              SizedBox(
                height: 256.h,
                child: Image.asset(
                  'assets/images/auth_illustration.jpeg',
                  fit: BoxFit.cover,
                ),
              ),
              Padding(
                padding: EdgeInsets.fromLTRB(
                  Insets.reg,
                  0,
                  Insets.reg,
                  Insets.md,
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    Text(
                      _isLogin
                          ? 'Welcome Back'
                          : 'Join our reading\ncommunity.',
                      style: AppTextStyle.heroTitle.copyWith(
                        color: AppColors.ink,
                      ),
                      textAlign: TextAlign.center,
                    ),
                    Insets.sm.verticalSpace,
                    Text(
                      _isLogin
                          ? "Login to borrow, lend, and connect with readers near you"
                          : 'Create an account to borrow, lend, and connect with readers near you.',
                      style: AppTextStyle.heroBody.copyWith(
                        color: AppColors.onSurfaceVariant,
                      ),
                      textAlign: TextAlign.center,
                    ),
                    Insets.md.verticalSpace,
                    Form(
                      key: formKey,
                      child: _isLogin
                          ? LoginFields(
                              emailController: _emailController,
                              passwordController: _passwordController,
                              onSubmit: _submit,
                            )
                          : Column(
                              crossAxisAlignment: CrossAxisAlignment.stretch,
                              children: [
                                AppTextField(
                                  controller: _nameController,
                                  label: 'Username',
                                  textInputAction: TextInputAction.next,
                                  autofillHints: const [AutofillHints.name],
                                  validator: AuthValidators.name,
                                ),
                                Insets.sm.verticalSpace,
                                AppTextField(
                                  controller: _emailController,
                                  label: 'Email',
                                  hint: 'you@example.com',
                                  keyboardType: TextInputType.emailAddress,
                                  textInputAction: TextInputAction.next,
                                  autofillHints: const [AutofillHints.email],
                                  validator: AuthValidators.email,
                                ),
                                Insets.sm.verticalSpace,
                                AppTextField(
                                  controller: _passwordController,
                                  label: 'Password',
                                  obscureText: true,
                                  textInputAction: TextInputAction.next,
                                  autofillHints: const [AutofillHints.password],
                                  validator: AuthValidators.password,
                                ),
                                Insets.sm.verticalSpace,
                                AppTextField(
                                  controller: _confirmPasswordController,
                                  label: 'Confirm Password',
                                  obscureText: true,
                                  textInputAction: TextInputAction.done,
                                  autofillHints: const [AutofillHints.password],
                                  validator: (value) {
                                    final passwordError =
                                        AuthValidators.password(value);
                                    if (passwordError != null) {
                                      return passwordError;
                                    }
                                    if (value != _passwordController.text) {
                                      return 'Passwords do not match';
                                    }
                                    return null;
                                  },
                                  onSubmitted: (_) => _submit(),
                                ),
                              ],
                            ),
                    ),
                    Insets.md.verticalSpace,
                    PrimaryButton(
                      label: _isLogin ? 'Log in' : 'Create account',
                      expand: true,
                      isLoading: authState.isLoading,
                      onPressed: _submit,
                    ),
                    Insets.md.verticalSpace,
                    Padding(
                      padding: EdgeInsets.only(top: Insets.sm),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text(
                            _isLogin
                                ? 'Don’t have an account?'
                                : 'Already have an account?',
                            style: AppTextStyle.heroBody.copyWith(
                              color: AppColors.onSurfaceVariant,
                            ),
                          ),
                          TextButton(
                            onPressed: () {
                              setState(() {
                                _isLogin = !_isLogin;
                                _signUpSucceeded = false;
                              });
                            },
                            child: Text(
                              _isLogin ? 'Sign up' : 'Log in',
                              style: AppTextStyle.viewAll.copyWith(
                                color: AppColors.brandGreen,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                    40.verticalSpace,
                    Padding(
                      padding: EdgeInsets.symmetric(horizontal: Insets.sm),
                      child: Text(
                        "By continuing, you agree to BookaBook's Terms of "
                        'Service and confirm you have read our Privacy '
                        'Policy.',
                        textAlign: TextAlign.center,
                        style: AppTextStyle.statLabel.copyWith(
                          color: AppColors.outline,
                          height: 1.6,
                          letterSpacing: 0.6.sp,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  String _messageFor(Object error) {
    if (error is Failure) {
      return authFriendlyMessage(error);
    }
    return 'Something went wrong. Please try again.';
  }
}
