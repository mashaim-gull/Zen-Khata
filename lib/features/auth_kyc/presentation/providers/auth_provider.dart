/// auth_provider.dart
///
/// Real Supabase-backed auth state for Zen Khata.
/// The [appAuthStateProvider] is the single source of truth that GoRouter
/// uses to decide where to redirect the user.

library;

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

import '../../../../core/error/failures.dart';
import '../../data/datasources/auth_remote_datasource.dart';
import '../../data/datasources/kyc_remote_datasource.dart';
import '../../data/repositories/auth_repository_impl.dart';
import '../../data/repositories/kyc_repository_impl.dart';
import '../../domain/repositories/auth_repository.dart';
import '../../domain/repositories/kyc_repository.dart';

part 'auth_provider.g.dart';

// ─── Auth state enum ─────────────────────────────────────────────────────────

/// Every possible state the router needs to know about.
enum AppAuthState {
  loading,
  unauthenticated,
  kycNotSubmitted,
  kycPending,
  kycRejected,
  authenticated,
  admin,
}

// ─── Supabase client provider ────────────────────────────────────────────────

/// Exposes the raw Supabase client. Mockable in tests.
@riverpod
SupabaseClient supabaseClient(Ref ref) => Supabase.instance.client;

// ─── Auth state stream ────────────────────────────────────────────────────────

/// Emits a [AuthState] whenever auth state changes.
@riverpod
Stream<AuthState> authStateStream(Ref ref) {
  final client = ref.watch(supabaseClientProvider);
  return client.auth.onAuthStateChange;
}

// ─── Repository providers ─────────────────────────────────────────────────────

/// Provides the auth datasource.
@riverpod
AuthRemoteDataSource authRemoteDataSource(Ref ref) {
  return AuthRemoteDataSource(ref.watch(supabaseClientProvider));
}

/// Provides the KYC datasource.
@riverpod
KycRemoteDataSource kycRemoteDataSource(Ref ref) {
  return KycRemoteDataSource(ref.watch(supabaseClientProvider));
}

/// Provides the [AuthRepository] implementation.
@riverpod
AuthRepository authRepository(Ref ref) {
  return AuthRepositoryImpl(ref.watch(authRemoteDataSourceProvider));
}

/// Provides the [KycRepository] implementation.
@riverpod
KycRepository kycRepository(Ref ref) {
  return KycRepositoryImpl(ref.watch(kycRemoteDataSourceProvider));
}

// ─── Core auth state provider ─────────────────────────────────────────────────

/// The single source of truth for what the router should do.
///
/// Reads the current Supabase session + profiles row and maps it to an
/// [AppAuthState]. GoRouter's [refreshListenable] triggers a re-evaluation
/// whenever auth changes.
///
/// Invalidated by [authStateStreamProvider] on every auth event.
@riverpod
Future<AppAuthState> appAuthState(Ref ref) async {
  // Re-run whenever auth stream emits (login, logout, token refresh).
  ref.watch(authStateStreamProvider);

  final client = ref.read(supabaseClientProvider);
  final session = client.auth.currentSession;

  // No session, or session is expired (refresh token dead/pending) → go to login.
  if (session == null || session.isExpired) return AppAuthState.unauthenticated;

  // Fetch profile to determine role + KYC status.
  try {
    final data = await client
        .from('profiles')
        .select()
        .eq('id', session.user.id)
        .single();

    final role = data['role'] as String? ?? 'user';
    final kycStatus = data['kyc_status'] as String? ?? 'not_submitted';
    final isBlocked = data['is_blocked'] as bool? ?? false;

    // Blocked users are treated as unauthenticated.
    if (isBlocked) return AppAuthState.unauthenticated;

    // Admin bypasses KYC.
    if (role == 'admin') return AppAuthState.admin;

    return switch (kycStatus) {
      'approved' => AppAuthState.authenticated,
      'pending' => AppAuthState.kycPending,
      'rejected' || 'resubmit' => AppAuthState.kycRejected,
      _ => AppAuthState.kycNotSubmitted,
    };
  } catch (_) {
    // Profile fetch failed — treat as unauthenticated.
    return AppAuthState.unauthenticated;
  }
}

// ─── Convenience providers ────────────────────────────────────────────────────

/// Returns the current user's ID, or null if not authenticated.
@riverpod
String? currentUserId(Ref ref) {
  return ref.watch(supabaseClientProvider).auth.currentUser?.id;
}

/// Returns the current Failure from the auth state, or null.
@riverpod
Failure? authFailure(Ref ref) => null; // Populated by sign-in/sign-up notifiers.
