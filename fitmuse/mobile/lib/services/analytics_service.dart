import 'package:firebase_analytics/firebase_analytics.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class AnalyticsService {
  AnalyticsService(this._analytics);

  final FirebaseAnalytics _analytics;

  Future<void> logAppOpen() => _analytics.logAppOpen();
  Future<void> onboardingCompleted() => _analytics.logEvent(name: 'onboarding_completed');
  Future<void> outfitRequested() => _analytics.logEvent(name: 'outfit_generate_request');
  Future<void> outfitSuccess() => _analytics.logEvent(name: 'outfit_generate_success');
  Future<void> outfitFailed() => _analytics.logEvent(name: 'outfit_generate_fail');
  Future<void> postCreated() => _analytics.logEvent(name: 'post_created');
  Future<void> likeClicked() => _analytics.logEvent(name: 'like_clicked');
}

final analyticsProvider = Provider<AnalyticsService>((ref) {
  final analytics = FirebaseAnalytics.instance;
  return AnalyticsService(analytics);
});

final firebaseInitializationProvider = FutureProvider<void>((ref) async {
  await Firebase.initializeApp();
});
