import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'core/app_router.dart';
import 'core/theme.dart';
import 'services/analytics_service.dart';
import 'services/supabase_initializer.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  SupabaseInitializer.ensureInitialized();
  runApp(const ProviderScope(child: FitMuseApp()));
}

class FitMuseApp extends ConsumerWidget {
  const FitMuseApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final router = ref.watch(appRouterProvider);
    final analytics = ref.watch(analyticsProvider);

    return MaterialApp.router(
      title: 'FitMuse',
      theme: buildLightTheme(),
      darkTheme: buildDarkTheme(),
      themeMode: ThemeMode.system,
      routerConfig: router,
      builder: (context, child) {
        analytics.logAppOpen();
        return child ?? const SizedBox.shrink();
      },
    );
  }
}
