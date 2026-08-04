// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'offline_sync_service.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

String _$offlineSyncServiceHash() =>
    r'2b3f1f154836999ba259cacbdc1ea12bc4006702';

/// See also [offlineSyncService].
@ProviderFor(offlineSyncService)
final offlineSyncServiceProvider =
    AutoDisposeProvider<OfflineSyncService>.internal(
  offlineSyncService,
  name: r'offlineSyncServiceProvider',
  debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
      ? null
      : _$offlineSyncServiceHash,
  dependencies: null,
  allTransitiveDependencies: null,
);

@Deprecated('Will be removed in 3.0. Use Ref instead')
// ignore: unused_element
typedef OfflineSyncServiceRef = AutoDisposeProviderRef<OfflineSyncService>;
String _$connectivitySyncWatcherHash() =>
    r'bd68f93e4e6390fccd8e4943fa74541fb9b10240';

/// Watches [isOnlineProvider] and calls [OfflineSyncService.sync] whenever
/// the device comes back online.
///
/// Copied from [connectivitySyncWatcher].
@ProviderFor(connectivitySyncWatcher)
final connectivitySyncWatcherProvider = AutoDisposeProvider<void>.internal(
  connectivitySyncWatcher,
  name: r'connectivitySyncWatcherProvider',
  debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
      ? null
      : _$connectivitySyncWatcherHash,
  dependencies: null,
  allTransitiveDependencies: null,
);

@Deprecated('Will be removed in 3.0. Use Ref instead')
// ignore: unused_element
typedef ConnectivitySyncWatcherRef = AutoDisposeProviderRef<void>;
// ignore_for_file: type=lint
// ignore_for_file: subtype_of_sealed_class, invalid_use_of_internal_member, invalid_use_of_visible_for_testing_member, deprecated_member_use_from_same_package
