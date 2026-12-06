import 'package:book_a_book/src/core/router/router_enum.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import '../../../../core/supabase/supabase_providers.dart';
import '../../../../core/theme/app_text_style.dart';
import '../../../../core/theme/app_theme.dart';
import '../../../../core/theme/color.dart';
import '../../../../core/widgets/buttons.dart';
import '../widgets/available_section.dart';
import '../widgets/genres_grid.dart';
import '../widgets/home_bottom_nav.dart';
import '../widgets/home_search_bar.dart';

class HomeScreen extends ConsumerStatefulWidget {
  const HomeScreen({super.key});

  @override
  ConsumerState<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends ConsumerState<HomeScreen> {
  int _navIndex = 0;

  String _initialsFromName(String? name) {
    if (name == null || name.trim().isEmpty) return '?';
    final parts = name.trim().split(RegExp(r'\s+'));
    if (parts.length == 1) return parts.first[0].toUpperCase();
    return '${parts.first[0]}${parts.last[0]}'.toUpperCase();
  }

  String _displayNameFromSession() {
    final session = ref.watch(currentSessionProvider);
    final meta = session?.user.userMetadata;
    final name =
        (meta?['full_name'] as String?) ??
        (meta?['name'] as String?) ??
        session?.user.email?.split('@').first;
    return name?.trim().isNotEmpty == true ? name! : 'there';
  }

  void _onNavTap(int i) {
    setState(() => _navIndex = i);
    switch (i) {
      case HomeBottomNav.listIndex:
        context.go(AppRoute.listBook.path);
      case 0:
        break;
      case 1:
        context.go(AppRoute.books.path);
      case 3:
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Activity is not wired up yet.')),
        );
      case 4:
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Profile is not wired up yet.')),
        );
    }
  }

  @override
  Widget build(BuildContext context) {
    final session = ref.watch(currentSessionProvider);
    final displayName = _displayNameFromSession();
    final initials = _initialsFromName(
      (session?.user.userMetadata?['full_name'] as String?) ??
          (session?.user.userMetadata?['name'] as String?),
    );

    return Scaffold(
      backgroundColor: AppColors.white,
      body: SafeArea(
        child: Column(
          children: [
            Padding(
              padding: EdgeInsets.symmetric(
                horizontal: Insets.reg,
                vertical: Insets.sm,
              ),
              child: SizedBox(
                height: 64.h,
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(
                          Icons.menu_book_rounded,
                          size: 22.w,
                          color: AppColors.primary,
                        ),
                        Insets.sm.horizontalSpace,
                        Text(
                          'BookaBook',
                          style: AppTextStyle.cardTitle.copyWith(
                            color: AppColors.primary,
                          ),
                        ),
                      ],
                    ),
                    ClipOval(
                      child: Image.asset(
                        'assets/images/home_profile.jpeg',
                        width: 40.w,
                        height: 40.w,
                        fit: BoxFit.cover,
                        errorBuilder: (_, _, _) => CircleAvatar(
                          radius: 20.r,
                          backgroundColor: AppColors.onboardingGreen,
                          child: Text(
                            initials,
                            style: AppTextStyle.label.copyWith(
                              color: AppColors.brandGreen,
                            ),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
            Expanded(
              child: SingleChildScrollView(
                padding: EdgeInsets.only(bottom: Insets.xl),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Padding(
                      padding: EdgeInsets.symmetric(horizontal: Insets.reg),
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.end,
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                _greeting(),
                                style: AppTextStyle.heroTitle.copyWith(
                                  color: AppColors.primary,
                                ),
                              ),
                              Text(
                                displayName,
                                style: AppTextStyle.heroTitle.copyWith(
                                  color: AppColors.primary,
                                ),
                              ),
                              Text(
                                'Your next good read is nearby.',
                                style: AppTextStyle.heroBody.copyWith(
                                  color: AppColors.onSurfaceVariant,
                                ),
                              ),
                            ],
                          ),
                          TextButton.icon(
                            onPressed: () {},
                            icon: Icon(
                              Icons.location_on_outlined,
                              size: 16.w,
                              color: AppColors.primaryContainer,
                            ),
                            label: Text(
                              'Yaba,\nLagos',
                              textAlign: TextAlign.center,
                              style: AppTextStyle.stepBody.copyWith(
                                color: AppColors.primaryContainer,
                              ),
                            ),
                            style: TextButton.styleFrom(
                              padding: EdgeInsets.symmetric(
                                horizontal: Insets.sm,
                              ),
                              minimumSize: Size.zero,
                            ),
                          ),
                        ],
                      ),
                    ),
                    Insets.md.verticalSpace,
                    HomeSearchBar(
                      onTap: () => context.go(AppRoute.books.path),
                      onFilterTap: () {
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(
                            content: Text('Filters are not wired up yet.'),
                          ),
                        );
                      },
                    ),
                    Insets.lg.verticalSpace,
                    GenresGrid(
                      onGenreTap: (genre) =>
                          context.push(AppRoute.books.path, extra: genre),
                    ),
                    Insets.lg.verticalSpace,
                    AvailableSection(
                      onViewAll: () => context.push(AppRoute.books.path),
                    ),
                    Insets.md.verticalSpace,
                    Padding(
                      padding: EdgeInsets.symmetric(horizontal: Insets.md),
                      child: SecondaryButton(
                        label: 'Explore all books',
                        icon: Icons.arrow_forward,
                        expand: true,
                        onPressed: () => context.push(AppRoute.books.path),
                      ),
                    ),
                    Insets.lg.verticalSpace,
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
      bottomNavigationBar: HomeBottomNav(
        currentIndex: _navIndex,
        onTap: _onNavTap,
        onListTap: () => _onNavTap(HomeBottomNav.listIndex),
      ),
    );
  }

  String _greeting() {
    final hour = DateTime.now().hour;
    if (hour < 12) return 'Good morning,';
    if (hour < 17) return 'Good afternoon,';
    return 'Good evening,';
  }
}
