/// settings_provider.dart
///
/// Riverpod provider for persisting the user's theme preference in Hive.

library;

import 'package:flutter/material.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

import '../../../../core/constants/app_constants.dart';

part 'settings_provider.g.dart';

const _themeModeKey = 'theme_mode';

@Riverpod(keepAlive: true)
class ThemeModeNotifier extends _$ThemeModeNotifier {
  @override
  ThemeMode build() {
    final box = Hive.box(HiveBoxNames.settings);
    final stored = box.get(_themeModeKey, defaultValue: 'system') as String;
    return switch (stored) {
      'light' => ThemeMode.light,
      'dark' => ThemeMode.dark,
      _ => ThemeMode.system,
    };
  }

  Future<void> setTheme(ThemeMode mode) async {
    final box = Hive.box(HiveBoxNames.settings);
    final modeStr = switch (mode) {
      ThemeMode.light => 'light',
      ThemeMode.dark => 'dark',
      _ => 'system',
    };
    await box.put(_themeModeKey, modeStr);
    state = mode;
  }
}

// ─── Locale notifier ─────────────────────────────────────────────────────────

@Riverpod(keepAlive: true)
class AppLocaleNotifier extends _$AppLocaleNotifier {
  static const _key = 'locale';

  @override
  Locale build() {
    final box = Hive.box(HiveBoxNames.settings);
    final stored = box.get(_key) as String?;
    if (stored == null) {
      // Auto-detect device locale
      final deviceLanguage = WidgetsBinding.instance.platformDispatcher.locale.languageCode;
      if (deviceLanguage == 'ur') {
        return const Locale('ur');
      }
      return const Locale('en');
    }
    return Locale(stored);
  }

  Future<void> setLocale(Locale locale) async {
    final box = Hive.box(HiveBoxNames.settings);
    await box.put(_key, locale.languageCode);
    state = locale;
  }
}

// ─── App Lock notifier (Local cache for instant boot check) ─────────────────

@Riverpod(keepAlive: true)
class AppLockEnabledNotifier extends _$AppLockEnabledNotifier {
  static const _key = 'app_lock_enabled';

  @override
  bool build() {
    final box = Hive.box(HiveBoxNames.settings);
    return box.get(_key, defaultValue: false) as bool;
  }

  Future<void> setLockEnabled(bool enabled) async {
    final box = Hive.box(HiveBoxNames.settings);
    await box.put(_key, enabled);
    state = enabled;

    // Sync with Supabase in background if user is authenticated
    try {
      final client = Supabase.instance.client;
      final userId = client.auth.currentUser?.id;
      if (userId != null) {
        await client.from('profiles').update({'biometric_enabled': enabled}).eq('id', userId);
      }
    } catch (_) {}
  }
}
