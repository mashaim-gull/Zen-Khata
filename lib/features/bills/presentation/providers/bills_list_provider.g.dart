// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'bills_list_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

String _$billItemsHash() => r'7435acdaac9fb1b9a18b887ef06bf5d6518a5ccf';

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

/// See also [billItems].
@ProviderFor(billItems)
const billItemsProvider = BillItemsFamily();

/// See also [billItems].
class BillItemsFamily extends Family<AsyncValue<List<BillItemEntity>>> {
  /// See also [billItems].
  const BillItemsFamily();

  /// See also [billItems].
  BillItemsProvider call(
    String billId,
  ) {
    return BillItemsProvider(
      billId,
    );
  }

  @override
  BillItemsProvider getProviderOverride(
    covariant BillItemsProvider provider,
  ) {
    return call(
      provider.billId,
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
  String? get name => r'billItemsProvider';
}

/// See also [billItems].
class BillItemsProvider
    extends AutoDisposeFutureProvider<List<BillItemEntity>> {
  /// See also [billItems].
  BillItemsProvider(
    String billId,
  ) : this._internal(
          (ref) => billItems(
            ref as BillItemsRef,
            billId,
          ),
          from: billItemsProvider,
          name: r'billItemsProvider',
          debugGetCreateSourceHash:
              const bool.fromEnvironment('dart.vm.product')
                  ? null
                  : _$billItemsHash,
          dependencies: BillItemsFamily._dependencies,
          allTransitiveDependencies: BillItemsFamily._allTransitiveDependencies,
          billId: billId,
        );

  BillItemsProvider._internal(
    super._createNotifier, {
    required super.name,
    required super.dependencies,
    required super.allTransitiveDependencies,
    required super.debugGetCreateSourceHash,
    required super.from,
    required this.billId,
  }) : super.internal();

  final String billId;

  @override
  Override overrideWith(
    FutureOr<List<BillItemEntity>> Function(BillItemsRef provider) create,
  ) {
    return ProviderOverride(
      origin: this,
      override: BillItemsProvider._internal(
        (ref) => create(ref as BillItemsRef),
        from: from,
        name: null,
        dependencies: null,
        allTransitiveDependencies: null,
        debugGetCreateSourceHash: null,
        billId: billId,
      ),
    );
  }

  @override
  AutoDisposeFutureProviderElement<List<BillItemEntity>> createElement() {
    return _BillItemsProviderElement(this);
  }

  @override
  bool operator ==(Object other) {
    return other is BillItemsProvider && other.billId == billId;
  }

  @override
  int get hashCode {
    var hash = _SystemHash.combine(0, runtimeType.hashCode);
    hash = _SystemHash.combine(hash, billId.hashCode);

    return _SystemHash.finish(hash);
  }
}

@Deprecated('Will be removed in 3.0. Use Ref instead')
// ignore: unused_element
mixin BillItemsRef on AutoDisposeFutureProviderRef<List<BillItemEntity>> {
  /// The parameter `billId` of this provider.
  String get billId;
}

class _BillItemsProviderElement
    extends AutoDisposeFutureProviderElement<List<BillItemEntity>>
    with BillItemsRef {
  _BillItemsProviderElement(super.provider);

  @override
  String get billId => (origin as BillItemsProvider).billId;
}

String _$billDetailsHash() => r'e43a316d366fa1881825b842c08e83a148438807';

/// See also [billDetails].
@ProviderFor(billDetails)
const billDetailsProvider = BillDetailsFamily();

/// See also [billDetails].
class BillDetailsFamily extends Family<AsyncValue<BillEntity?>> {
  /// See also [billDetails].
  const BillDetailsFamily();

  /// See also [billDetails].
  BillDetailsProvider call(
    String billId,
  ) {
    return BillDetailsProvider(
      billId,
    );
  }

  @override
  BillDetailsProvider getProviderOverride(
    covariant BillDetailsProvider provider,
  ) {
    return call(
      provider.billId,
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
  String? get name => r'billDetailsProvider';
}

/// See also [billDetails].
class BillDetailsProvider extends AutoDisposeFutureProvider<BillEntity?> {
  /// See also [billDetails].
  BillDetailsProvider(
    String billId,
  ) : this._internal(
          (ref) => billDetails(
            ref as BillDetailsRef,
            billId,
          ),
          from: billDetailsProvider,
          name: r'billDetailsProvider',
          debugGetCreateSourceHash:
              const bool.fromEnvironment('dart.vm.product')
                  ? null
                  : _$billDetailsHash,
          dependencies: BillDetailsFamily._dependencies,
          allTransitiveDependencies:
              BillDetailsFamily._allTransitiveDependencies,
          billId: billId,
        );

  BillDetailsProvider._internal(
    super._createNotifier, {
    required super.name,
    required super.dependencies,
    required super.allTransitiveDependencies,
    required super.debugGetCreateSourceHash,
    required super.from,
    required this.billId,
  }) : super.internal();

  final String billId;

  @override
  Override overrideWith(
    FutureOr<BillEntity?> Function(BillDetailsRef provider) create,
  ) {
    return ProviderOverride(
      origin: this,
      override: BillDetailsProvider._internal(
        (ref) => create(ref as BillDetailsRef),
        from: from,
        name: null,
        dependencies: null,
        allTransitiveDependencies: null,
        debugGetCreateSourceHash: null,
        billId: billId,
      ),
    );
  }

  @override
  AutoDisposeFutureProviderElement<BillEntity?> createElement() {
    return _BillDetailsProviderElement(this);
  }

  @override
  bool operator ==(Object other) {
    return other is BillDetailsProvider && other.billId == billId;
  }

  @override
  int get hashCode {
    var hash = _SystemHash.combine(0, runtimeType.hashCode);
    hash = _SystemHash.combine(hash, billId.hashCode);

    return _SystemHash.finish(hash);
  }
}

@Deprecated('Will be removed in 3.0. Use Ref instead')
// ignore: unused_element
mixin BillDetailsRef on AutoDisposeFutureProviderRef<BillEntity?> {
  /// The parameter `billId` of this provider.
  String get billId;
}

class _BillDetailsProviderElement
    extends AutoDisposeFutureProviderElement<BillEntity?> with BillDetailsRef {
  _BillDetailsProviderElement(super.provider);

  @override
  String get billId => (origin as BillDetailsProvider).billId;
}

String _$billsListHash() => r'ce8843e13b900684bedc31480c34c816fb3abed6';

/// See also [BillsList].
@ProviderFor(BillsList)
final billsListProvider =
    AutoDisposeAsyncNotifierProvider<BillsList, List<BillEntity>>.internal(
  BillsList.new,
  name: r'billsListProvider',
  debugGetCreateSourceHash:
      const bool.fromEnvironment('dart.vm.product') ? null : _$billsListHash,
  dependencies: null,
  allTransitiveDependencies: null,
);

typedef _$BillsList = AutoDisposeAsyncNotifier<List<BillEntity>>;
// ignore_for_file: type=lint
// ignore_for_file: subtype_of_sealed_class, invalid_use_of_internal_member, invalid_use_of_visible_for_testing_member, deprecated_member_use_from_same_package
