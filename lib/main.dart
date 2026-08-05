/// main.dart
///
/// Zen Khata application entry point.
///
/// Initialization order (must be respected):
///   1. WidgetsFlutterBinding
///   2. Firebase (needed before FCM can work)
///   3. Hive (must open boxes before ProviderScope reads them)
///   4. Supabase (session restored from secure storage)
///   5. ProviderScope → runApp
///
/// A [ProviderScope] override is used to inject the [appThemeModeProvider]
/// default from the persisted Hive setting.
library;

import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:zen_khata/l10n/app_localizations.dart';
import 'core/config/env.dart';
import 'core/constants/app_constants.dart';
import 'core/storage/hive_service.dart';
import 'core/theme/app_theme.dart';
import 'core/services/notification_service.dart';
import 'features/auth_kyc/presentation/providers/auth_provider.dart';
import 'features/settings/presentation/providers/settings_provider.dart';
import 'firebase_options.dart';
import 'routing/app_router.dart';

part 'main.g.dart';

// ─── Theme mode provider ──────────────────────────────────────────────────────

/// Persisted theme mode — read from Hive on startup, updated by Settings.
@riverpod
class AppThemeMode extends _$AppThemeMode {
  static const _key = 'theme_mode';

  @override
  ThemeMode build() {
    // Read persisted value from Hive settings box.
    final stored = HiveService.getSetting<String?>(_key);
    return switch (stored) {
      'dark' => ThemeMode.dark,
      'light' => ThemeMode.light,
      _ => ThemeMode.system,
    };
  }

  Future<void> setMode(ThemeMode mode) async {
    state = mode;
    await HiveService.saveSetting(_key, mode.name);
  }
}

// ─── Entry point ──────────────────────────────────────────────────────────────

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // Lock to portrait on mobile (web/tablet can rotate freely).
  await SystemChrome.setPreferredOrientations([
    DeviceOrientation.portraitUp,
    DeviceOrientation.portraitDown,
  ]);

  // ── Env validation ────────────────────────────────────────────
  // Throws a clear StateError if --dart-define-from-file was not passed.
  Env.assertConfigured();

  // ── Firebase ─────────────────────────────────────────────────────────────────
  // NOTE: Add google-services.json (Android) and GoogleService-Info.plist
  // (iOS) to the respective platform folders before this will compile.
  // Wrap in try/catch so the app doesn't hard-crash during development
  // when the files are not yet present.
  try {
    await Firebase.initializeApp(
      options: DefaultFirebaseOptions.currentPlatform,
    );
  } catch (e) {
    debugPrint(
      '[main] Firebase init skipped (files not yet added): $e',
    );
  }

  // ── Hive local cache ──────────────────────────────────────────────────
  await HiveService.init();

  // ── Supabase ──────────────────────────────────────────────────────────
  // Replace the placeholder values in app_constants.dart once you have
  // created your Supabase project.
  // NOTE: publishableKey replaces anonKey in supabase_flutter >=2.x.
  // The constant is renamed in Phase 2 after testing. Suppressed for now.
  await Supabase.initialize(
    url: Env.supabaseUrl,
    // ignore: deprecated_member_use
    anonKey: Env.supabaseAnonKey,
    debug: !Env.isProduction,
  );

  // ── Local Notifications ──────────────────────────────────────────────────
  final container = ProviderContainer();
  await container.read(notificationServiceProvider).initialize();

  runApp(UncontrolledProviderScope(container: container, child: const ZenKhataApp()));
}

// ─── Root widget ──────────────────────────────────────────────────────────────

class ZenKhataApp extends ConsumerWidget {
  const ZenKhataApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final router = ref.watch(appRouterProvider);
    final themeMode = ref.watch(appThemeModeProvider);
    final locale = ref.watch(appLocaleNotifierProvider);

    // Listen to auth state changes to sync FCM token
    ref.listen(appAuthStateProvider, (previous, next) {
      next.whenData((state) {
        final notifService = ref.read(notificationServiceProvider);
        if (state == AppAuthState.authenticated || state == AppAuthState.admin) {
          notifService.requestPermissionAndSyncToken();
        } else if (state == AppAuthState.unauthenticated) {
          notifService.clearToken();
        }
      });
    });

    return MaterialApp.router(
      // ── SEO / metadata ────────────────────────────────────────────────
      title: AppConstants.appName,
      debugShowCheckedModeBanner: false,

      // ── i18n / L10n ──────────────────────────────────────────────────
      locale: locale,
      localizationsDelegates: [
        AppLocalizations.delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
      ],
      supportedLocales: const [
        Locale('en'),
        Locale('ur'),
      ],

      // ── Theme ─────────────────────────────────────────────────────────
      theme: AppTheme.light,
      darkTheme: AppTheme.dark,
      themeMode: themeMode,

      // ── Router ────────────────────────────────────────────────────────
      routerConfig: router,
    );
  }
}
