// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'auth_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

String _$supabaseClientHash() => r'de6240783d7dddb57e07d034deb0ddf8e2fcc3e4';

/// Exposes the raw Supabase client. Mockable in tests.
///
/// Copied from [supabaseClient].
@ProviderFor(supabaseClient)
final supabaseClientProvider = AutoDisposeProvider<SupabaseClient>.internal(
  supabaseClient,
  name: r'supabaseClientProvider',
  debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
      ? null
      : _$supabaseClientHash,
  dependencies: null,
  allTransitiveDependencies: null,
);

@Deprecated('Will be removed in 3.0. Use Ref instead')
// ignore: unused_element
typedef SupabaseClientRef = AutoDisposeProviderRef<SupabaseClient>;
String _$authStateStreamHash() => r'be2b86045f58f8c9142beeffc015a9f772fe4323';

/// Emits a [AuthState] whenever auth state changes.
///
/// Copied from [authStateStream].
@ProviderFor(authStateStream)
final authStateStreamProvider = AutoDisposeStreamProvider<AuthState>.internal(
  authStateStream,
  name: r'authStateStreamProvider',
  debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
      ? null
      : _$authStateStreamHash,
  dependencies: null,
  allTransitiveDependencies: null,
);

@Deprecated('Will be removed in 3.0. Use Ref instead')
// ignore: unused_element
typedef AuthStateStreamRef = AutoDisposeStreamProviderRef<AuthState>;
String _$authRemoteDataSourceHash() =>
    r'da8758ced99513de1126181d45360aba213404d6';

/// Provides the auth datasource.
///
/// Copied from [authRemoteDataSource].
@ProviderFor(authRemoteDataSource)
final authRemoteDataSourceProvider =
    AutoDisposeProvider<AuthRemoteDataSource>.internal(
  authRemoteDataSource,
  name: r'authRemoteDataSourceProvider',
  debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
      ? null
      : _$authRemoteDataSourceHash,
  dependencies: null,
  allTransitiveDependencies: null,
);

@Deprecated('Will be removed in 3.0. Use Ref instead')
// ignore: unused_element
typedef AuthRemoteDataSourceRef = AutoDisposeProviderRef<AuthRemoteDataSource>;
String _$kycRemoteDataSourceHash() =>
    r'f733bedfbb6fd476cbb24839bce96cd622d18fd3';

/// Provides the KYC datasource.
///
/// Copied from [kycRemoteDataSource].
@ProviderFor(kycRemoteDataSource)
final kycRemoteDataSourceProvider =
    AutoDisposeProvider<KycRemoteDataSource>.internal(
  kycRemoteDataSource,
  name: r'kycRemoteDataSourceProvider',
  debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
      ? null
      : _$kycRemoteDataSourceHash,
  dependencies: null,
  allTransitiveDependencies: null,
);

@Deprecated('Will be removed in 3.0. Use Ref instead')
// ignore: unused_element
typedef KycRemoteDataSourceRef = AutoDisposeProviderRef<KycRemoteDataSource>;
String _$authRepositoryHash() => r'87396bbc29e604ed15ee440f11a409ca5b2d6bfd';

/// Provides the [AuthRepository] implementation.
///
/// Copied from [authRepository].
@ProviderFor(authRepository)
final authRepositoryProvider = AutoDisposeProvider<AuthRepository>.internal(
  authRepository,
  name: r'authRepositoryProvider',
  debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
      ? null
      : _$authRepositoryHash,
  dependencies: null,
  allTransitiveDependencies: null,
);

@Deprecated('Will be removed in 3.0. Use Ref instead')
// ignore: unused_element
typedef AuthRepositoryRef = AutoDisposeProviderRef<AuthRepository>;
String _$kycRepositoryHash() => r'47a971e0679d7e32385369be81f5948ab98976df';

/// Provides the [KycRepository] implementation.
///
/// Copied from [kycRepository].
@ProviderFor(kycRepository)
final kycRepositoryProvider = AutoDisposeProvider<KycRepository>.internal(
  kycRepository,
  name: r'kycRepositoryProvider',
  debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
      ? null
      : _$kycRepositoryHash,
  dependencies: null,
  allTransitiveDependencies: null,
);

@Deprecated('Will be removed in 3.0. Use Ref instead')
// ignore: unused_element
typedef KycRepositoryRef = AutoDisposeProviderRef<KycRepository>;
String _$appAuthStateHash() => r'0c0ed16feeab4175f11119c80e5be6f356e4be61';

/// The single source of truth for what the router should do.
///
/// Reads the current Supabase session + profiles row and maps it to an
/// [AppAuthState]. GoRouter's [refreshListenable] triggers a re-evaluation
/// whenever auth changes.
///
/// Invalidated by [authStateStreamProvider] on every auth event.
///
/// Copied from [appAuthState].
@ProviderFor(appAuthState)
final appAuthStateProvider = AutoDisposeFutureProvider<AppAuthState>.internal(
  appAuthState,
  name: r'appAuthStateProvider',
  debugGetCreateSourceHash:
      const bool.fromEnvironment('dart.vm.product') ? null : _$appAuthStateHash,
  dependencies: null,
  allTransitiveDependencies: null,
);

@Deprecated('Will be removed in 3.0. Use Ref instead')
// ignore: unused_element
typedef AppAuthStateRef = AutoDisposeFutureProviderRef<AppAuthState>;
String _$currentUserIdHash() => r'e6afdd07e2621e2b8ae4c847c4b4a920b6b8071e';

/// Returns the current user's ID, or null if not authenticated.
///
/// Copied from [currentUserId].
@ProviderFor(currentUserId)
final currentUserIdProvider = AutoDisposeProvider<String?>.internal(
  currentUserId,
  name: r'currentUserIdProvider',
  debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
      ? null
      : _$currentUserIdHash,
  dependencies: null,
  allTransitiveDependencies: null,
);

@Deprecated('Will be removed in 3.0. Use Ref instead')
// ignore: unused_element
typedef CurrentUserIdRef = AutoDisposeProviderRef<String?>;
String _$authFailureHash() => r'34066bc76c31f412179106e67dc076516445098d';

/// Returns the current Failure from the auth state, or null.
///
/// Copied from [authFailure].
@ProviderFor(authFailure)
final authFailureProvider = AutoDisposeProvider<Failure?>.internal(
  authFailure,
  name: r'authFailureProvider',
  debugGetCreateSourceHash:
      const bool.fromEnvironment('dart.vm.product') ? null : _$authFailureHash,
  dependencies: null,
  allTransitiveDependencies: null,
);

@Deprecated('Will be removed in 3.0. Use Ref instead')
// ignore: unused_element
typedef AuthFailureRef = AutoDisposeProviderRef<Failure?>;
// ignore_for_file: type=lint
// ignore_for_file: subtype_of_sealed_class, invalid_use_of_internal_member, invalid_use_of_visible_for_testing_member, deprecated_member_use_from_same_package
