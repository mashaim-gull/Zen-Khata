// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'admin_providers.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

String _$adminRemoteDataSourceHash() =>
    r'd6cdbb800792b27395868d9579788599ba058b7d';

/// See also [adminRemoteDataSource].
@ProviderFor(adminRemoteDataSource)
final adminRemoteDataSourceProvider =
    AutoDisposeProvider<AdminRemoteDataSource>.internal(
  adminRemoteDataSource,
  name: r'adminRemoteDataSourceProvider',
  debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
      ? null
      : _$adminRemoteDataSourceHash,
  dependencies: null,
  allTransitiveDependencies: null,
);

@Deprecated('Will be removed in 3.0. Use Ref instead')
// ignore: unused_element
typedef AdminRemoteDataSourceRef
    = AutoDisposeProviderRef<AdminRemoteDataSource>;
String _$adminRepositoryHash() => r'5c5c755a3d72c2545edce3fc4e16c4390904350c';

/// See also [adminRepository].
@ProviderFor(adminRepository)
final adminRepositoryProvider = AutoDisposeProvider<AdminRepository>.internal(
  adminRepository,
  name: r'adminRepositoryProvider',
  debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
      ? null
      : _$adminRepositoryHash,
  dependencies: null,
  allTransitiveDependencies: null,
);

@Deprecated('Will be removed in 3.0. Use Ref instead')
// ignore: unused_element
typedef AdminRepositoryRef = AutoDisposeProviderRef<AdminRepository>;
String _$kycSubmissionListHash() => r'b98bf5227325789f9c025002f25a72c2b724e771';

/// Copied from Dart SDK
class _SystemHash {
  _SystemHash._();

  static int combine(int hash, int value) {
    // ignore: parameter_assignments
    hash = 0x1fffffff & (hash + value);
    // ignore: parameter_assignments
    hash = 0x1fffffff & (hash + ((0x0007ffff & hash) << 10));
    return hash ^ (hash >> 6);
  }

  static int finish(int hash) {
    // ignore: parameter_assignments
    hash = 0x1fffffff & (hash + ((0x03ffffff & hash) << 3));
    // ignore: parameter_assignments
    hash = hash ^ (hash >> 11);
    return 0x1fffffff & (hash + ((0x00003fff & hash) << 15));
  }
}

/// Fetches KYC submissions for the given [status] tab.
///
/// Copied from [kycSubmissionList].
@ProviderFor(kycSubmissionList)
const kycSubmissionListProvider = KycSubmissionListFamily();

/// Fetches KYC submissions for the given [status] tab.
///
/// Copied from [kycSubmissionList].
class KycSubmissionListFamily
    extends Family<AsyncValue<List<KycSubmissionEntity>>> {
  /// Fetches KYC submissions for the given [status] tab.
  ///
  /// Copied from [kycSubmissionList].
  const KycSubmissionListFamily();

  /// Fetches KYC submissions for the given [status] tab.
  ///
  /// Copied from [kycSubmissionList].
  KycSubmissionListProvider call({
    required String status,
  }) {
    return KycSubmissionListProvider(
      status: status,
    );
  }

  @override
  KycSubmissionListProvider getProviderOverride(
    covariant KycSubmissionListProvider provider,
  ) {
    return call(
      status: provider.status,
    );
  }

  static const Iterable<ProviderOrFamily>? _dependencies = null;

  @override
  Iterable<ProviderOrFamily>? get dependencies => _dependencies;

  static const Iterable<ProviderOrFamily>? _allTransitiveDependencies = null;

  @override
  Iterable<ProviderOrFamily>? get allTransitiveDependencies =>
      _allTransitiveDependencies;

  @override
  String? get name => r'kycSubmissionListProvider';
}

/// Fetches KYC submissions for the given [status] tab.
///
/// Copied from [kycSubmissionList].
class KycSubmissionListProvider
    extends AutoDisposeFutureProvider<List<KycSubmissionEntity>> {
  /// Fetches KYC submissions for the given [status] tab.
  ///
  /// Copied from [kycSubmissionList].
  KycSubmissionListProvider({
    required String status,
  }) : this._internal(
          (ref) => kycSubmissionList(
            ref as KycSubmissionListRef,
            status: status,
          ),
          from: kycSubmissionListProvider,
          name: r'kycSubmissionListProvider',
          debugGetCreateSourceHash:
              const bool.fromEnvironment('dart.vm.product')
                  ? null
                  : _$kycSubmissionListHash,
          dependencies: KycSubmissionListFamily._dependencies,
          allTransitiveDependencies:
              KycSubmissionListFamily._allTransitiveDependencies,
          status: status,
        );

  KycSubmissionListProvider._internal(
    super._createNotifier, {
    required super.name,
    required super.dependencies,
    required super.allTransitiveDependencies,
    required super.debugGetCreateSourceHash,
    required super.from,
    required this.status,
  }) : super.internal();

  final String status;

  @override
  Override overrideWith(
    FutureOr<List<KycSubmissionEntity>> Function(KycSubmissionListRef provider)
        create,
  ) {
    return ProviderOverride(
      origin: this,
      override: KycSubmissionListProvider._internal(
        (ref) => create(ref as KycSubmissionListRef),
        from: from,
        name: null,
        dependencies: null,
        allTransitiveDependencies: null,
        debugGetCreateSourceHash: null,
        status: status,
      ),
    );
  }

  @override
  AutoDisposeFutureProviderElement<List<KycSubmissionEntity>> createElement() {
    return _KycSubmissionListProviderElement(this);
  }

  @override
  bool operator ==(Object other) {
    return other is KycSubmissionListProvider && other.status == status;
  }

  @override
  int get hashCode {
    var hash = _SystemHash.combine(0, runtimeType.hashCode);
    hash = _SystemHash.combine(hash, status.hashCode);

    return _SystemHash.finish(hash);
  }
}

@Deprecated('Will be removed in 3.0. Use Ref instead')
// ignore: unused_element
mixin KycSubmissionListRef
    on AutoDisposeFutureProviderRef<List<KycSubmissionEntity>> {
  /// The parameter `status` of this provider.
  String get status;
}

class _KycSubmissionListProviderElement
    extends AutoDisposeFutureProviderElement<List<KycSubmissionEntity>>
    with KycSubmissionListRef {
  _KycSubmissionListProviderElement(super.provider);

  @override
  String get status => (origin as KycSubmissionListProvider).status;
}

String _$kycSignedUrlHash() => r'814e2730ebe60b0a132d301b16b15b6aa1bad8c4';

/// Fetches a signed URL for a storage path — returns null on permission error.
///
/// Copied from [kycSignedUrl].
@ProviderFor(kycSignedUrl)
const kycSignedUrlProvider = KycSignedUrlFamily();

/// Fetches a signed URL for a storage path — returns null on permission error.
///
/// Copied from [kycSignedUrl].
class KycSignedUrlFamily extends Family<AsyncValue<String?>> {
  /// Fetches a signed URL for a storage path — returns null on permission error.
  ///
  /// Copied from [kycSignedUrl].
  const KycSignedUrlFamily();

  /// Fetches a signed URL for a storage path — returns null on permission error.
  ///
  /// Copied from [kycSignedUrl].
  KycSignedUrlProvider call(
    String storagePath,
  ) {
    return KycSignedUrlProvider(
      storagePath,
    );
  }

  @override
  KycSignedUrlProvider getProviderOverride(
    covariant KycSignedUrlProvider provider,
  ) {
    return call(
      provider.storagePath,
    );
  }

  static const Iterable<ProviderOrFamily>? _dependencies = null;

  @override
  Iterable<ProviderOrFamily>? get dependencies => _dependencies;

  static const Iterable<ProviderOrFamily>? _allTransitiveDependencies = null;

  @override
  Iterable<ProviderOrFamily>? get allTransitiveDependencies =>
      _allTransitiveDependencies;

  @override
  String? get name => r'kycSignedUrlProvider';
}

/// Fetches a signed URL for a storage path — returns null on permission error.
///
/// Copied from [kycSignedUrl].
class KycSignedUrlProvider extends AutoDisposeFutureProvider<String?> {
  /// Fetches a signed URL for a storage path — returns null on permission error.
  ///
  /// Copied from [kycSignedUrl].
  KycSignedUrlProvider(
    String storagePath,
  ) : this._internal(
          (ref) => kycSignedUrl(
            ref as KycSignedUrlRef,
            storagePath,
          ),
          from: kycSignedUrlProvider,
          name: r'kycSignedUrlProvider',
          debugGetCreateSourceHash:
              const bool.fromEnvironment('dart.vm.product')
                  ? null
                  : _$kycSignedUrlHash,
          dependencies: KycSignedUrlFamily._dependencies,
          allTransitiveDependencies:
              KycSignedUrlFamily._allTransitiveDependencies,
          storagePath: storagePath,
        );

  KycSignedUrlProvider._internal(
    super._createNotifier, {
    required super.name,
    required super.dependencies,
    required super.allTransitiveDependencies,
    required super.debugGetCreateSourceHash,
    required super.from,
    required this.storagePath,
  }) : super.internal();

  final String storagePath;

  @override
  Override overrideWith(
    FutureOr<String?> Function(KycSignedUrlRef provider) create,
  ) {
    return ProviderOverride(
      origin: this,
      override: KycSignedUrlProvider._internal(
        (ref) => create(ref as KycSignedUrlRef),
        from: from,
        name: null,
        dependencies: null,
        allTransitiveDependencies: null,
        debugGetCreateSourceHash: null,
        storagePath: storagePath,
      ),
    );
  }

  @override
  AutoDisposeFutureProviderElement<String?> createElement() {
    return _KycSignedUrlProviderElement(this);
  }

  @override
  bool operator ==(Object other) {
    return other is KycSignedUrlProvider && other.storagePath == storagePath;
  }

  @override
  int get hashCode {
    var hash = _SystemHash.combine(0, runtimeType.hashCode);
    hash = _SystemHash.combine(hash, storagePath.hashCode);

    return _SystemHash.finish(hash);
  }
}

@Deprecated('Will be removed in 3.0. Use Ref instead')
// ignore: unused_element
mixin KycSignedUrlRef on AutoDisposeFutureProviderRef<String?> {
  /// The parameter `storagePath` of this provider.
  String get storagePath;
}

class _KycSignedUrlProviderElement
    extends AutoDisposeFutureProviderElement<String?> with KycSignedUrlRef {
  _KycSignedUrlProviderElement(super.provider);

  @override
  String get storagePath => (origin as KycSignedUrlProvider).storagePath;
}

String _$adminUserListHash() => r'c96f869f216c9b217dbd258691b75e9c76c91349';

/// See also [adminUserList].
@ProviderFor(adminUserList)
const adminUserListProvider = AdminUserListFamily();

/// See also [adminUserList].
class AdminUserListFamily
    extends Family<AsyncValue<List<Map<String, dynamic>>>> {
  /// See also [adminUserList].
  const AdminUserListFamily();

  /// See also [adminUserList].
  AdminUserListProvider call({
    String? search,
    String? kycStatus,
    int page = 0,
  }) {
    return AdminUserListProvider(
      search: search,
      kycStatus: kycStatus,
      page: page,
    );
  }

  @override
  AdminUserListProvider getProviderOverride(
    covariant AdminUserListProvider provider,
  ) {
    return call(
      search: provider.search,
      kycStatus: provider.kycStatus,
      page: provider.page,
    );
  }

  static const Iterable<ProviderOrFamily>? _dependencies = null;

  @override
  Iterable<ProviderOrFamily>? get dependencies => _dependencies;

  static const Iterable<ProviderOrFamily>? _allTransitiveDependencies = null;

  @override
  Iterable<ProviderOrFamily>? get allTransitiveDependencies =>
      _allTransitiveDependencies;

  @override
  String? get name => r'adminUserListProvider';
}

/// See also [adminUserList].
class AdminUserListProvider
    extends AutoDisposeFutureProvider<List<Map<String, dynamic>>> {
  /// See also [adminUserList].
  AdminUserListProvider({
    String? search,
    String? kycStatus,
    int page = 0,
  }) : this._internal(
          (ref) => adminUserList(
            ref as AdminUserListRef,
            search: search,
            kycStatus: kycStatus,
            page: page,
          ),
          from: adminUserListProvider,
          name: r'adminUserListProvider',
          debugGetCreateSourceHash:
              const bool.fromEnvironment('dart.vm.product')
                  ? null
                  : _$adminUserListHash,
          dependencies: AdminUserListFamily._dependencies,
          allTransitiveDependencies:
              AdminUserListFamily._allTransitiveDependencies,
          search: search,
          kycStatus: kycStatus,
          page: page,
        );

  AdminUserListProvider._internal(
    super._createNotifier, {
    required super.name,
    required super.dependencies,
    required super.allTransitiveDependencies,
    required super.debugGetCreateSourceHash,
    required super.from,
    required this.search,
    required this.kycStatus,
    required this.page,
  }) : super.internal();

  final String? search;
  final String? kycStatus;
  final int page;

  @override
  Override overrideWith(
    FutureOr<List<Map<String, dynamic>>> Function(AdminUserListRef provider)
        create,
  ) {
    return ProviderOverride(
      origin: this,
      override: AdminUserListProvider._internal(
        (ref) => create(ref as AdminUserListRef),
        from: from,
        name: null,
        dependencies: null,
        allTransitiveDependencies: null,
        debugGetCreateSourceHash: null,
        search: search,
        kycStatus: kycStatus,
        page: page,
      ),
    );
  }

  @override
  AutoDisposeFutureProviderElement<List<Map<String, dynamic>>> createElement() {
    return _AdminUserListProviderElement(this);
  }

  @override
  bool operator ==(Object other) {
    return other is AdminUserListProvider &&
        other.search == search &&
        other.kycStatus == kycStatus &&
        other.page == page;
  }

  @override
  int get hashCode {
    var hash = _SystemHash.combine(0, runtimeType.hashCode);
    hash = _SystemHash.combine(hash, search.hashCode);
    hash = _SystemHash.combine(hash, kycStatus.hashCode);
    hash = _SystemHash.combine(hash, page.hashCode);

    return _SystemHash.finish(hash);
  }
}

@Deprecated('Will be removed in 3.0. Use Ref instead')
// ignore: unused_element
mixin AdminUserListRef
    on AutoDisposeFutureProviderRef<List<Map<String, dynamic>>> {
  /// The parameter `search` of this provider.
  String? get search;

  /// The parameter `kycStatus` of this provider.
  String? get kycStatus;

  /// The parameter `page` of this provider.
  int get page;
}

class _AdminUserListProviderElement
    extends AutoDisposeFutureProviderElement<List<Map<String, dynamic>>>
    with AdminUserListRef {
  _AdminUserListProviderElement(super.provider);

  @override
  String? get search => (origin as AdminUserListProvider).search;
  @override
  String? get kycStatus => (origin as AdminUserListProvider).kycStatus;
  @override
  int get page => (origin as AdminUserListProvider).page;
}

String _$platformStatsHash() => r'2a5bf8612adf98c0b64ae7f0b2bc868084841161';

/// See also [platformStats].
@ProviderFor(platformStats)
final platformStatsProvider = AutoDisposeFutureProvider<PlatformStats>.internal(
  platformStats,
  name: r'platformStatsProvider',
  debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
      ? null
      : _$platformStatsHash,
  dependencies: null,
  allTransitiveDependencies: null,
);

@Deprecated('Will be removed in 3.0. Use Ref instead')
// ignore: unused_element
typedef PlatformStatsRef = AutoDisposeFutureProviderRef<PlatformStats>;
String _$adminBusinessListHash() => r'79596a6f1011d809edfe3fe735192d5e1c6da2ff';

/// See also [adminBusinessList].
@ProviderFor(adminBusinessList)
const adminBusinessListProvider = AdminBusinessListFamily();

/// See also [adminBusinessList].
class AdminBusinessListFamily
    extends Family<AsyncValue<List<Map<String, dynamic>>>> {
  /// See also [adminBusinessList].
  const AdminBusinessListFamily();

  /// See also [adminBusinessList].
  AdminBusinessListProvider call({
    String? search,
    int page = 0,
  }) {
    return AdminBusinessListProvider(
      search: search,
      page: page,
    );
  }

  @override
  AdminBusinessListProvider getProviderOverride(
    covariant AdminBusinessListProvider provider,
  ) {
    return call(
      search: provider.search,
      page: provider.page,
    );
  }

  static const Iterable<ProviderOrFamily>? _dependencies = null;

  @override
  Iterable<ProviderOrFamily>? get dependencies => _dependencies;

  static const Iterable<ProviderOrFamily>? _allTransitiveDependencies = null;

  @override
  Iterable<ProviderOrFamily>? get allTransitiveDependencies =>
      _allTransitiveDependencies;

  @override
  String? get name => r'adminBusinessListProvider';
}

/// See also [adminBusinessList].
class AdminBusinessListProvider
    extends AutoDisposeFutureProvider<List<Map<String, dynamic>>> {
  /// See also [adminBusinessList].
  AdminBusinessListProvider({
    String? search,
    int page = 0,
  }) : this._internal(
          (ref) => adminBusinessList(
            ref as AdminBusinessListRef,
            search: search,
            page: page,
          ),
          from: adminBusinessListProvider,
          name: r'adminBusinessListProvider',
          debugGetCreateSourceHash:
              const bool.fromEnvironment('dart.vm.product')
                  ? null
                  : _$adminBusinessListHash,
          dependencies: AdminBusinessListFamily._dependencies,
          allTransitiveDependencies:
              AdminBusinessListFamily._allTransitiveDependencies,
          search: search,
          page: page,
        );

  AdminBusinessListProvider._internal(
    super._createNotifier, {
    required super.name,
    required super.dependencies,
    required super.allTransitiveDependencies,
    required super.debugGetCreateSourceHash,
    required super.from,
    required this.search,
    required this.page,
  }) : super.internal();

  final String? search;
  final int page;

  @override
  Override overrideWith(
    FutureOr<List<Map<String, dynamic>>> Function(AdminBusinessListRef provider)
        create,
  ) {
    return ProviderOverride(
      origin: this,
      override: AdminBusinessListProvider._internal(
        (ref) => create(ref as AdminBusinessListRef),
        from: from,
        name: null,
        dependencies: null,
        allTransitiveDependencies: null,
        debugGetCreateSourceHash: null,
        search: search,
        page: page,
      ),
    );
  }

  @override
  AutoDisposeFutureProviderElement<List<Map<String, dynamic>>> createElement() {
    return _AdminBusinessListProviderElement(this);
  }

  @override
  bool operator ==(Object other) {
    return other is AdminBusinessListProvider &&
        other.search == search &&
        other.page == page;
  }

  @override
  int get hashCode {
    var hash = _SystemHash.combine(0, runtimeType.hashCode);
    hash = _SystemHash.combine(hash, search.hashCode);
    hash = _SystemHash.combine(hash, page.hashCode);

    return _SystemHash.finish(hash);
  }
}

@Deprecated('Will be removed in 3.0. Use Ref instead')
// ignore: unused_element
mixin AdminBusinessListRef
    on AutoDisposeFutureProviderRef<List<Map<String, dynamic>>> {
  /// The parameter `search` of this provider.
  String? get search;

  /// The parameter `page` of this provider.
  int get page;
}

class _AdminBusinessListProviderElement
    extends AutoDisposeFutureProviderElement<List<Map<String, dynamic>>>
    with AdminBusinessListRef {
  _AdminBusinessListProviderElement(super.provider);

  @override
  String? get search => (origin as AdminBusinessListProvider).search;
  @override
  int get page => (origin as AdminBusinessListProvider).page;
}

String _$adminTransactionListHash() =>
    r'7ac40d70d3a40a9eee3fcbfca9684697dba53f09';

/// See also [adminTransactionList].
@ProviderFor(adminTransactionList)
const adminTransactionListProvider = AdminTransactionListFamily();

/// See also [adminTransactionList].
class AdminTransactionListFamily
    extends Family<AsyncValue<List<Map<String, dynamic>>>> {
  /// See also [adminTransactionList].
  const AdminTransactionListFamily();

  /// See also [adminTransactionList].
  AdminTransactionListProvider call({
    String? search,
    int page = 0,
  }) {
    return AdminTransactionListProvider(
      search: search,
      page: page,
    );
  }

  @override
  AdminTransactionListProvider getProviderOverride(
    covariant AdminTransactionListProvider provider,
  ) {
    return call(
      search: provider.search,
      page: provider.page,
    );
  }

  static const Iterable<ProviderOrFamily>? _dependencies = null;

  @override
  Iterable<ProviderOrFamily>? get dependencies => _dependencies;

  static const Iterable<ProviderOrFamily>? _allTransitiveDependencies = null;

  @override
  Iterable<ProviderOrFamily>? get allTransitiveDependencies =>
      _allTransitiveDependencies;

  @override
  String? get name => r'adminTransactionListProvider';
}

/// See also [adminTransactionList].
class AdminTransactionListProvider
    extends AutoDisposeFutureProvider<List<Map<String, dynamic>>> {
  /// See also [adminTransactionList].
  AdminTransactionListProvider({
    String? search,
    int page = 0,
  }) : this._internal(
          (ref) => adminTransactionList(
            ref as AdminTransactionListRef,
            search: search,
            page: page,
          ),
          from: adminTransactionListProvider,
          name: r'adminTransactionListProvider',
          debugGetCreateSourceHash:
              const bool.fromEnvironment('dart.vm.product')
                  ? null
                  : _$adminTransactionListHash,
          dependencies: AdminTransactionListFamily._dependencies,
          allTransitiveDependencies:
              AdminTransactionListFamily._allTransitiveDependencies,
          search: search,
          page: page,
        );

  AdminTransactionListProvider._internal(
    super._createNotifier, {
    required super.name,
    required super.dependencies,
    required super.allTransitiveDependencies,
    required super.debugGetCreateSourceHash,
    required super.from,
    required this.search,
    required this.page,
  }) : super.internal();

  final String? search;
  final int page;

  @override
  Override overrideWith(
    FutureOr<List<Map<String, dynamic>>> Function(
            AdminTransactionListRef provider)
        create,
  ) {
    return ProviderOverride(
      origin: this,
      override: AdminTransactionListProvider._internal(
        (ref) => create(ref as AdminTransactionListRef),
        from: from,
        name: null,
        dependencies: null,
        allTransitiveDependencies: null,
        debugGetCreateSourceHash: null,
        search: search,
        page: page,
      ),
    );
  }

  @override
  AutoDisposeFutureProviderElement<List<Map<String, dynamic>>> createElement() {
    return _AdminTransactionListProviderElement(this);
  }

  @override
  bool operator ==(Object other) {
    return other is AdminTransactionListProvider &&
        other.search == search &&
        other.page == page;
  }

  @override
  int get hashCode {
    var hash = _SystemHash.combine(0, runtimeType.hashCode);
    hash = _SystemHash.combine(hash, search.hashCode);
    hash = _SystemHash.combine(hash, page.hashCode);

    return _SystemHash.finish(hash);
  }
}

@Deprecated('Will be removed in 3.0. Use Ref instead')
// ignore: unused_element
mixin AdminTransactionListRef
    on AutoDisposeFutureProviderRef<List<Map<String, dynamic>>> {
  /// The parameter `search` of this provider.
  String? get search;

  /// The parameter `page` of this provider.
  int get page;
}

class _AdminTransactionListProviderElement
    extends AutoDisposeFutureProviderElement<List<Map<String, dynamic>>>
    with AdminTransactionListRef {
  _AdminTransactionListProviderElement(super.provider);

  @override
  String? get search => (origin as AdminTransactionListProvider).search;
  @override
  int get page => (origin as AdminTransactionListProvider).page;
}

String _$adminAppSettingsHash() => r'770864789d5f45186fa795cc22e5f582d7d3059a';

/// See also [adminAppSettings].
@ProviderFor(adminAppSettings)
final adminAppSettingsProvider =
    AutoDisposeFutureProvider<Map<String, String>>.internal(
  adminAppSettings,
  name: r'adminAppSettingsProvider',
  debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
      ? null
      : _$adminAppSettingsHash,
  dependencies: null,
  allTransitiveDependencies: null,
);

@Deprecated('Will be removed in 3.0. Use Ref instead')
// ignore: unused_element
typedef AdminAppSettingsRef = AutoDisposeFutureProviderRef<Map<String, String>>;
String _$kycActionNotifierHash() => r'5345f0a9f0acc39746781f29ada48f036a096b4b';

/// See also [KycActionNotifier].
@ProviderFor(KycActionNotifier)
final kycActionNotifierProvider =
    NotifierProvider<KycActionNotifier, KycActionState>.internal(
  KycActionNotifier.new,
  name: r'kycActionNotifierProvider',
  debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
      ? null
      : _$kycActionNotifierHash,
  dependencies: null,
  allTransitiveDependencies: null,
);

typedef _$KycActionNotifier = Notifier<KycActionState>;
String _$userBlockNotifierHash() => r'9ab5cf8f10c268e204309dbc5579f6bd1e037083';

/// See also [UserBlockNotifier].
@ProviderFor(UserBlockNotifier)
final userBlockNotifierProvider =
    NotifierProvider<UserBlockNotifier, AsyncValue<void>>.internal(
  UserBlockNotifier.new,
  name: r'userBlockNotifierProvider',
  debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
      ? null
      : _$userBlockNotifierHash,
  dependencies: null,
  allTransitiveDependencies: null,
);

typedef _$UserBlockNotifier = Notifier<AsyncValue<void>>;
String _$appSettingsActionNotifierHash() =>
    r'18d5ac6be8f03a47686f94dc9bf21717faa506b5';

/// See also [AppSettingsActionNotifier].
@ProviderFor(AppSettingsActionNotifier)
final appSettingsActionNotifierProvider = AutoDisposeNotifierProvider<
    AppSettingsActionNotifier, AsyncValue<void>>.internal(
  AppSettingsActionNotifier.new,
  name: r'appSettingsActionNotifierProvider',
  debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
      ? null
      : _$appSettingsActionNotifierHash,
  dependencies: null,
  allTransitiveDependencies: null,
);

typedef _$AppSettingsActionNotifier = AutoDisposeNotifier<AsyncValue<void>>;
String _$announcementActionNotifierHash() =>
    r'5a287398d1acc85b478b5929e30eb66146efe310';

/// See also [AnnouncementActionNotifier].
@ProviderFor(AnnouncementActionNotifier)
final announcementActionNotifierProvider = AutoDisposeNotifierProvider<
    AnnouncementActionNotifier, AsyncValue<void>>.internal(
  AnnouncementActionNotifier.new,
  name: r'announcementActionNotifierProvider',
  debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
      ? null
      : _$announcementActionNotifierHash,
  dependencies: null,
  allTransitiveDependencies: null,
);

typedef _$AnnouncementActionNotifier = AutoDisposeNotifier<AsyncValue<void>>;
// ignore_for_file: type=lint
// ignore_for_file: subtype_of_sealed_class, invalid_use_of_internal_member, invalid_use_of_visible_for_testing_member, deprecated_member_use_from_same_package
