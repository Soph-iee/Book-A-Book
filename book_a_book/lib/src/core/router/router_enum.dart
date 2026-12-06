enum AppRoute {
  home('/'),
  onboardingWelcome('/onboarding/welcome'),
  onboardingGenres('/onboarding/genres'),
  onboardingHowItWorks('/onboarding/how-it-works'),
  onboardingLocation('/onboarding/location'),
  onboardingResults('/onboarding/results'),
  signIn('/sign-in'),
  signUp('/sign-up'),
  locationGate('/location-gate'),
  listBook('/list-book'),
  books('/books'),
  borrowDates('/books/:id/borrow-dates'),
  borrowConfidence('/books/:id/borrow-confidence'),
  bookDetail('/books/:id');

  const AppRoute(this.path);

  final String path;

  static String bookDetailPath(int id) => '/books/$id';
}
