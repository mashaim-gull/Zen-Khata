library;

import 'dart:convert';
import 'package:crypto/crypto.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../../settings/presentation/providers/settings_provider.dart';

part 'app_lock_provider.g.dart';

enum AppLockStatus {
  loading,
  setup,    // No PIN set yet
  locked,   // PIN set, needs unlock
  unlocked, // PIN set and verified in current session
}

class AppLockState {
  const AppLockState({
    required this.status,
    this.failedAttempts = 0,
    this.error,
  });

  final AppLockStatus status;
  final int failedAttempts;
  final String? error;

  AppLockState copyWith({
    AppLockStatus? status,
    int? failedAttempts,
    String? error,
    bool clearError = false,
  }) =>
      AppLockState(
        status: status ?? this.status,
        failedAttempts: failedAttempts ?? this.failedAttempts,
        error: clearError ? null : (error ?? this.error),
      );
}

@Riverpod(keepAlive: true)
class AppLockNotifier extends _$AppLockNotifier with WidgetsBindingObserver {
  final _storage = const FlutterSecureStorage();
  static const _pinHashKey = 'zen_khata_pin_hash';
  static const _saltKey = 'zen_khata_pin_salt';

  DateTime? _backgroundTime;

  @override
  AppLockState build() {
    _init();

    WidgetsBinding.instance.addObserver(this);
    ref.onDispose(() {
      WidgetsBinding.instance.removeObserver(this);
    });

    return const AppLockState(status: AppLockStatus.loading);
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState appState) {
    if (appState == AppLifecycleState.paused || appState == AppLifecycleState.inactive) {
      final isEnabled = ref.read(appLockEnabledNotifierProvider);
      if (state.status == AppLockStatus.unlocked && isEnabled) {
        _backgroundTime = DateTime.now();
      }
    } else if (appState == AppLifecycleState.resumed) {
      if (_backgroundTime != null) {
        final elapsed = DateTime.now().difference(_backgroundTime!);
        if (elapsed > const Duration(seconds: 30)) {
          state = state.copyWith(status: AppLockStatus.locked);
        }
        _backgroundTime = null;
      }
    }
  }

  Future<void> _init() async {
    final hash = await _storage.read(key: _pinHashKey);
    final isLockEnabled = ref.read(appLockEnabledNotifierProvider);
    
    if (hash == null) {
      state = state.copyWith(status: AppLockStatus.setup);
    } else if (!isLockEnabled) {
      state = state.copyWith(status: AppLockStatus.unlocked);
    } else {
      state = state.copyWith(status: AppLockStatus.locked);
    }
  }

  String _hashPin(String pin, String salt) {
    final bytes = utf8.encode(pin + salt);
    final digest = sha256.convert(bytes);
    return digest.toString();
  }

  /// Sets a new PIN. This is called during onboarding or after a forced reset.
  Future<void> setupPin(String pin) async {
    state = state.copyWith(error: null, clearError: true);
    try {
      // Generate a simple timestamp-based salt per install
      final salt = DateTime.now().millisecondsSinceEpoch.toString();
      final hash = _hashPin(pin, salt);

      await _storage.write(key: _saltKey, value: salt);
      await _storage.write(key: _pinHashKey, value: hash);

      state = state.copyWith(status: AppLockStatus.unlocked, failedAttempts: 0);
    } catch (e) {
      state = state.copyWith(error: 'Failed to save PIN.');
    }
  }

  /// Unlocks the app if the PIN matches.
  /// If incorrect 5 times, returns false and expects the caller to route to OTP.
  Future<bool> unlockWithPin(String pin) async {
    state = state.copyWith(error: null, clearError: true);
    
    final storedHash = await _storage.read(key: _pinHashKey);
    final salt = await _storage.read(key: _saltKey);

    if (storedHash == null || salt == null) {
      state = state.copyWith(status: AppLockStatus.setup);
      return false;
    }

    final inputHash = _hashPin(pin, salt);

    if (inputHash == storedHash) {
      state = state.copyWith(status: AppLockStatus.unlocked, failedAttempts: 0);
      return true;
    } else {
      final newAttempts = state.failedAttempts + 1;
      if (newAttempts >= 5) {
        state = state.copyWith(
            failedAttempts: newAttempts,
            error: 'Too many failed attempts. Please re-verify your identity.');
        return false;
      } else {
        state = state.copyWith(
            failedAttempts: newAttempts,
            error: 'Incorrect PIN. ${5 - newAttempts} attempts remaining.');
        return false;
      }
    }
  }

  /// Unlocks the app via biometric authentication.
  void unlockWithBiometrics() {
    state = state.copyWith(status: AppLockStatus.unlocked, failedAttempts: 0);
  }

  /// Called after successful OTP re-verification to force a PIN reset
  Future<void> resetLockout() async {
    await _storage.delete(key: _pinHashKey);
    await _storage.delete(key: _saltKey);
    state = const AppLockState(status: AppLockStatus.setup, failedAttempts: 0);
  }
}
