import 'dart:async';

import 'package:book_a_book/src/core/router/invalid_book_route.dart';
import 'package:book_a_book/src/core/router/router_enum.dart';
import 'package:book_a_book/src/features/onboarding/widgets/onboarding_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import '../../features/auth/presentation/screens/create_account_screen.dart';
import '../../features/books/presentation/screens/book_detail_screen.dart';
import '../../features/books/presentation/screens/borrow_confidence_screen.dart';
import '../../features/books/presentation/screens/borrow_date_screen.dart';
import '../../features/books/presentation/screens/books_screen.dart';
import '../../features/books/presentation/screens/list_book_screen.dart';
import '../../features/books/presentation/widgets/borrow_date_content.dart';
import '../../features/home/presentation/screens/home_screen.dart';
import '../../features/onboarding/presentation/location_gate_screen.dart';
import '../supabase/supabase_providers.dart';

final routerProvider = Provider<GoRouter>((ref) {
  final refresh = AuthRefreshNotifier(ref);
  ref.onDispose(refresh.dispose);

  return GoRouter(
    initialLocation: AppRoute.onboardingWelcome.path,

    refreshListenable: refresh,
    redirect: (_, state) {
      final hasSession = ref.read(currentSessionProvider) != null;
      final location = state.matchedLocation;
      final isAuthRoute =
          location == AppRoute.signIn.path || location == AppRoute.signUp.path;
      final isOnboardingRoute = location.startsWith('/onboarding');
      final isLocationGate = location == AppRoute.locationGate.path;

      if (hasSession && (isOnboardingRoute || isLocationGate || isAuthRoute)) {
        return AppRoute.home.path;
      }
      if (!hasSession && !isAuthRoute && !isOnboardingRoute) {
        return AppRoute.onboardingWelcome.path;
      }

      return null;
    },
    routes: [
      GoRoute(
        path: AppRoute.onboardingWelcome.path,
        name: AppRoute.onboardingWelcome.name,
        builder: (_, _) => const OnboardingScreen(),
      ),
      GoRoute(
        path: AppRoute.home.path,
        name: AppRoute.home.name,
        builder: (_, _) => const HomeScreen(),
      ),
      GoRoute(
        path: AppRoute.signIn.path,
        name: AppRoute.signIn.name,
        builder: (_, _) => const CreateAccountScreen(isLogin: true),
      ),
      GoRoute(
        path: AppRoute.signUp.path,
        name: AppRoute.signUp.name,
        builder: (_, _) => const CreateAccountScreen(isLogin: false),
      ),

      GoRoute(
        path: AppRoute.locationGate.path,
        name: AppRoute.locationGate.name,
        builder: (_, state) {
          final name = state.extra as String? ?? 'there';
          return LocationGateScreen(profileName: name);
        },
      ),
      GoRoute(
        path: AppRoute.books.path,
        name: AppRoute.books.name,
        builder: (_, _) => const BooksScreen(),
      ),
      GoRoute(
        path: AppRoute.listBook.path,
        name: AppRoute.listBook.name,
        builder: (_, _) => const ListBookScreen(),
      ),
      GoRoute(
        path: AppRoute.borrowDates.path,
        name: AppRoute.borrowDates.name,
        builder: (_, state) {
          final id = int.tryParse(state.pathParameters['id'] ?? '');
          if (id == null) return const InvalidBookRoute();
          return BorrowDateScreen(bookId: id);
        },
      ),
      GoRoute(
        path: AppRoute.borrowConfidence.path,
        name: AppRoute.borrowConfidence.name,
        builder: (_, state) {
          final id = int.tryParse(state.pathParameters['id'] ?? '');
          if (id == null) return const InvalidBookRoute();
          final selection = state.extra is BorrowDateSelection
              ? state.extra as BorrowDateSelection
              : null;
          return BorrowConfidenceScreen(bookId: id, selection: selection);
        },
      ),
      GoRoute(
        path: AppRoute.bookDetail.path,
        name: AppRoute.bookDetail.name,
        builder: (_, state) {
          final id = int.tryParse(state.pathParameters['id'] ?? '');
          if (id == null) return const InvalidBookRoute();
          return BookDetailScreen(bookId: id);
        },
      ),
    ],
  );
});

class AuthRefreshNotifier extends ChangeNotifier {
  AuthRefreshNotifier(Ref ref) {
    final adapter = ref.read(supabaseAdapterProvider);
    _subscription = adapter.auth.onAuthStateChange.listen((event) {
      notifyListeners();
    });
  }

  late final StreamSubscription<AuthState> _subscription;

  @override
  void dispose() {
    _subscription.cancel();
    super.dispose();
  }
}
