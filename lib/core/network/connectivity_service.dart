/// connectivity_service.dart
///
/// Wraps [connectivity_plus] in a Riverpod provider so any widget or
/// repository can reactively know when the device goes online/offline.
///
/// Usage:
///   final isOnline = ref.watch(isOnlineProvider);

library;

import 'dart:async';
import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'connectivity_service.g.dart';

// ─── Raw connectivity stream provider ────────────────────────────────────────

/// Emits a [List<ConnectivityResult>] whenever network state changes.
/// Kept package-private; consumers use [isOnlineProvider] instead.
@riverpod
Stream<List<ConnectivityResult>> connectivityStream(Ref ref) {
  return Connectivity().onConnectivityChanged;
}

// ─── Boolean convenience provider ────────────────────────────────────────────

/// `true` when at least one network interface (WiFi, mobile, ethernet) is
/// available.  `false` when the device is completely offline.
///
/// Defaults to `true` on the first frame (optimistic assumption); the value
/// corrects itself within milliseconds once the first event arrives.
@riverpod
bool isOnline(Ref ref) {
  final results = ref.watch(connectivityStreamProvider).valueOrNull;
  if (results == null) return true; // default — assume online
  return results.any((r) => r != ConnectivityResult.none);
}

// ─── Service class (for injection into repositories) ─────────────────────────

/// Injectable service that wraps [Connectivity] so repositories can check
/// the current state synchronously before making network calls.
class ConnectivityService {
  const ConnectivityService(this._connectivity);

  final Connectivity _connectivity;

  /// Performs a one-shot check of the current connectivity state.
  Future<bool> get isConnected async {
    final results = await _connectivity.checkConnectivity();
    return results.any((r) => r != ConnectivityResult.none);
  }
}

/// Provider for [ConnectivityService].
@riverpod
ConnectivityService connectivityService(Ref ref) {
  return ConnectivityService(Connectivity());
}
