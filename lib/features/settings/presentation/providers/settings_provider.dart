/// settings_provider.dart
///
/// Riverpod provider for persisting the user's theme preference in Hive.

library;

import 'package:flutter/material.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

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
