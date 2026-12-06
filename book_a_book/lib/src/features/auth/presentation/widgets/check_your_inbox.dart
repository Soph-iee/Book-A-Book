import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../core/theme/app_text_style.dart';
import '../../../../core/theme/app_theme.dart';
import '../../../../core/theme/color.dart';
import '../../../../core/widgets/app_logo.dart';
import '../../../../core/widgets/buttons.dart';

class CheckYourInbox extends StatelessWidget {
  const CheckYourInbox({
    super.key,
    required this.email,
    required this.onBackToSignIn,
    required this.onEditEmail,
  });

  final String email;
  final VoidCallback onBackToSignIn;
  final VoidCallback onEditEmail;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.surface,
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            padding: EdgeInsets.all(Insets.md),
            child: ConstrainedBox(
              constraints: BoxConstraints(maxWidth: 420.w),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  const Center(child: AppLogo(size: 30)),
                  Insets.xl.verticalSpace,
                  Center(
                    child: Container(
                      width: 88.w,
                      height: 88.w,
                      decoration: BoxDecoration(
                        color: AppColors.onboardingGreen,
                        borderRadius: AppRadius.lgAll,
                      ),
                      child: Icon(
                        Icons.mark_email_read_outlined,
                        size: 44.w,
                        color: AppColors.brandGreen,
                      ),
                    ),
                  ),
                  Insets.lg.verticalSpace,
                  Text(
                    'Check your inbox',
                    textAlign: TextAlign.center,
                    style: AppTextStyle.heroTitle.copyWith(
                      color: AppColors.brandGreen,
                      fontSize: 30.sp,
                    ),
                  ),
                  Insets.sm.verticalSpace,
                  Text(
                    'One more step to join the Book-A-Book community.',
                    textAlign: TextAlign.center,
                    style: AppTextStyle.heroBody.copyWith(
                      color: AppColors.inkMuted,
                    ),
                  ),
                  Insets.lg.verticalSpace,
                  Container(
                    padding: EdgeInsets.all(Insets.md),
                    decoration: BoxDecoration(
                      color: AppColors.white,
                      borderRadius: AppRadius.mdAll,
                      border: Border.all(color: AppColors.cardBorder),
                    ),
                    child: Row(
                      children: [
                        Icon(
                          Icons.email_outlined,
                          size: 24.w,
                          color: AppColors.brandGreen,
                        ),
                        Insets.md.horizontalSpace,
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                'Confirmation link sent to',
                                style: AppTextStyle.body.copyWith(
                                  color: AppColors.inkMuted,
                                ),
                              ),
                              Insets.xs.verticalSpace,
                              Text(
                                email,
                                overflow: TextOverflow.ellipsis,
                                style: AppTextStyle.featureTitle.copyWith(
                                  color: AppColors.ink,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                  Insets.md.verticalSpace,
                  Container(
                    padding: EdgeInsets.all(Insets.md),
                    decoration: BoxDecoration(
                      color: AppColors.white,
                      borderRadius: AppRadius.mdAll,
                    ),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Icon(
                          Icons.touch_app_outlined,
                          size: 22.w,
                          color: AppColors.brandGreen,
                        ),
                        Insets.sm.horizontalSpace,
                        Expanded(
                          child: Text(
                            'Open the email and tap its confirmation link. '
                            'You’ll return to Book-A-Book to continue.',
                            style: AppTextStyle.body.copyWith(
                              color: AppColors.inkMuted,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                  Insets.xl.verticalSpace,
                  PrimaryButton(
                    label: 'Back to sign in',
                    expand: true,
                    onPressed: onBackToSignIn,
                  ),
                  Insets.sm.verticalSpace,
                  Center(
                    child: TextLinkButton(
                      label: 'Use a different email',
                      onPressed: onEditEmail,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
