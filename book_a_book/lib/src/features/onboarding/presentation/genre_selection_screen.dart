import 'package:book_a_book/src/core/theme/app_text_style.dart';
import 'package:book_a_book/src/core/theme/app_theme.dart';
import 'package:book_a_book/src/core/theme/color.dart';
import 'package:book_a_book/src/core/widgets/buttons.dart';
import 'package:book_a_book/src/features/onboarding/presentation/location_onboarding_screen.dart';
import 'package:book_a_book/src/features/onboarding/widgets/genre_choice_tile.dart';
import 'package:book_a_book/src/features/onboarding/widgets/onboarding_content.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class GenreSelectionScreen extends ConsumerWidget {
  const GenreSelectionScreen({super.key, required this.onContinue});

  final VoidCallback onContinue;

  static const genres = <({String name, IconData icon, Color iconColor})>[
    (name: 'Fiction', icon: Icons.auto_stories, iconColor: AppColors.secondary),
    (
      name: 'African Literature',
      icon: Icons.public,
      iconColor: AppColors.primary,
    ),
    (name: 'Romance', icon: Icons.favorite, iconColor: AppColors.error),
    (name: 'Self Help', icon: Icons.psychology, iconColor: AppColors.tertiary),
    (name: 'Business', icon: Icons.trending_up, iconColor: AppColors.secondary),
    (
      name: 'Faith & Spirit',
      icon: Icons.auto_awesome,
      iconColor: AppColors.star,
    ),
    (name: 'Mystery', icon: Icons.fingerprint, iconColor: AppColors.ink),
    (name: 'Biography', icon: Icons.face, iconColor: AppColors.secondary),
  ];

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final controller = ref.watch(onboardingControllerProvider);
    return Scaffold(
      backgroundColor: AppColors.surface,
      body: SingleChildScrollView(
        child: Column(
          children: [
            const OnboardingTitle('What are you in the\nmood to read?'),
            Insets.sm.verticalSpace,
            const OnboardingBody(
              'Pick a few genres and we’ll help your next great read find you.',
            ),
            Insets.lg.verticalSpace,
            GridView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              padding: EdgeInsets.only(bottom: Insets.md),
              itemCount: genres.length,
              gridDelegate: SliverGridDelegateWithMaxCrossAxisExtent(
                maxCrossAxisExtent: 210.w,
                mainAxisExtent: 120.h,
                crossAxisSpacing: Insets.md,
                mainAxisSpacing: Insets.md,
              ),
              itemBuilder: (context, index) {
                final genre = genres[index];
                return GenreChoiceTile(
                  name: genre.name,
                  icon: genre.icon,
                  iconColor: genre.iconColor,
                  selected: controller.selectedGenres.contains(genre.name),
                  onTap: () => ref
                      .read(onboardingControllerProvider)
                      .toggleGenre(genre.name),
                );
              },
            ),
            Text(
              '${controller.selectedGenres.length} selected',
              style: AppTextStyle.statLabel.copyWith(color: AppColors.inkMuted),
            ),
            Insets.sm.verticalSpace,
            Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(Icons.swipe, size: 20.w, color: AppColors.surfaceTint),
                Insets.xs.horizontalSpace,
                Text(
                  'Swipe to continue, or tap below',
                  style: Theme.of(context).textTheme.bodySmall,
                ),
              ],
            ),
            Insets.sm.verticalSpace,

            PrimaryButton(
              label: 'See how it works',
              icon: Icons.arrow_forward,
              expand: true,
              onPressed: onContinue,
            ),
            TextLinkButton(label: 'I’ll choose later', onPressed: onContinue),
          ],
        ),
      ),
    );
  }
}
