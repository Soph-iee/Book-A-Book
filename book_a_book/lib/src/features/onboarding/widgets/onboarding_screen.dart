import 'package:book_a_book/src/core/theme/app_theme.dart';
import 'package:book_a_book/src/core/theme/color.dart';
import 'package:book_a_book/src/features/onboarding/presentation/genre_selection_screen.dart';
import 'package:book_a_book/src/features/onboarding/presentation/how_it_works_screen.dart';
import 'package:book_a_book/src/features/onboarding/presentation/location_onboarding_screen.dart';
import 'package:book_a_book/src/features/onboarding/presentation/welcome_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({super.key, this.showBack = true, this.header});

  final bool showBack;
  final Widget? header;

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  final PageController _pageController = PageController();
  int firstStep = 1;

  late final List<Widget> _pages;

  void _nextpage() {
    if (!_pageController.hasClients) return;
    _pageController.nextPage(
      duration: const Duration(milliseconds: 300),
      curve: Curves.easeInOut,
    );
  }

  @override
  void initState() {
    _pages = [
      WelcomeScreen(onContinue: _nextpage),
      GenreSelectionScreen(onContinue: _nextpage),

      HowItWorksScreen(onContinue: _nextpage),

      const LocationOnboardingScreen(),
    ];
    super.initState();
  }

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.surface,
      body: SafeArea(
        child: Column(
          children: [
            Expanded(
              child: PageView.builder(
                controller: _pageController,
                scrollDirection: Axis.horizontal,
                physics: PageScrollPhysics(),
                itemCount: _pages.length,
                onPageChanged: (index) {
                  setState(() {
                    firstStep = index;
                  });
                },
                itemBuilder: (context, index) => Padding(
                  padding: EdgeInsets.symmetric(horizontal: Insets.md),
                  child: _pages[index],
                ),
              ),
            ),
            if (widget.header != null)
              Padding(
                padding: EdgeInsets.fromLTRB(
                  Insets.md,
                  Insets.sm,
                  Insets.md,
                  0,
                ),
                child: widget.header,
              ),
          ],
        ),
      ),
    );
  }
}

class OnboardingProgressDots extends StatelessWidget {
  const OnboardingProgressDots({super.key, required this.step});

  final int step;

  @override
  Widget build(BuildContext context) => Semantics(
    label: 'Onboarding step $step of 5',
    child: Row(
      mainAxisSize: MainAxisSize.min,
      children: List.generate(5, (index) {
        final active = index + 1 == step;
        return Padding(
          padding: EdgeInsets.only(left: index == 0 ? 0 : Insets.xs),
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 180),
            width: active ? 22.w : 7.w,
            height: 7.w,
            decoration: BoxDecoration(
              color: active ? AppColors.brandGreen : AppColors.cardBorder,
              borderRadius: AppRadius.pillAll,
            ),
          ),
        );
      }),
    ),
  );
}
