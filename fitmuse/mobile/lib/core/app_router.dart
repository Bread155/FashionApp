import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../features/auth/auth_screen.dart';
import '../features/generator/outfit_generator_screen.dart';
import '../features/home/home_screen.dart';
import '../features/onboarding/onboarding_screen.dart';
import '../features/post/create_post_screen.dart';
import '../features/post/post_details_screen.dart';
import '../features/profile/profile_screen.dart';
import '../models/feed_item.dart';
import '../services/auth_service.dart';

final navigatorKeyProvider = Provider<GlobalKey<NavigatorState>>((ref) => GlobalKey<NavigatorState>());

final appRouterProvider = Provider<GoRouter>((ref) {
  final authService = ref.watch(authServiceProvider);
  final navigatorKey = ref.watch(navigatorKeyProvider);

  return GoRouter(
    navigatorKey: navigatorKey,
    initialLocation: '/auth',
    refreshListenable: authService,
    redirect: (context, state) {
      final loggedIn = authService.isAuthenticated;
      final loggingIn = state.matchedLocation == '/auth';
      if (!loggedIn && !loggingIn) {
        return '/auth';
      }
      if (loggedIn && loggingIn) {
        return '/home';
      }
      return null;
    },
    routes: [
      GoRoute(
        path: '/auth',
        builder: (context, state) => const AuthScreen(),
      ),
      GoRoute(
        path: '/onboarding',
        builder: (context, state) => const OnboardingScreen(),
      ),
      GoRoute(
        path: '/home',
        builder: (context, state) => const HomeScreen(),
        routes: [
          GoRoute(
            path: 'generator',
            builder: (context, state) => const OutfitGeneratorScreen(),
          ),
          GoRoute(
            path: 'post/create',
            builder: (context, state) => const CreatePostScreen(),
          ),
          GoRoute(
            path: 'post/:id',
            builder: (context, state) {
              final item = state.extra as FeedItem?;
              return PostDetailsScreen(item: item);
            },
          ),
          GoRoute(
            path: 'profile',
            builder: (context, state) => const ProfileScreen(),
          ),
        ],
      ),
    ],
  );
});
