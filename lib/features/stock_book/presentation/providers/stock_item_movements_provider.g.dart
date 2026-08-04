// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'stock_item_movements_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

String _$currentStockItemHash() => r'6335206e6104d8c813c6827c4db5313808698022';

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

/// See also [currentStockItem].
@ProviderFor(currentStockItem)
const currentStockItemProvider = CurrentStockItemFamily();

/// See also [currentStockItem].
class CurrentStockItemFamily extends Family<AsyncValue<StockItemEntity?>> {
  /// See also [currentStockItem].
  const CurrentStockItemFamily();

  /// See also [currentStockItem].
  CurrentStockItemProvider call(
    String itemId,
  ) {
    return CurrentStockItemProvider(
      itemId,
    );
  }

  @override
  CurrentStockItemProvider getProviderOverride(
    covariant CurrentStockItemProvider provider,
  ) {
    return call(
      provider.itemId,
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
  String? get name => r'currentStockItemProvider';
}

/// See also [currentStockItem].
class CurrentStockItemProvider
    extends AutoDisposeFutureProvider<StockItemEntity?> {
  /// See also [currentStockItem].
  CurrentStockItemProvider(
    String itemId,
  ) : this._internal(
          (ref) => currentStockItem(
            ref as CurrentStockItemRef,
            itemId,
          ),
          from: currentStockItemProvider,
          name: r'currentStockItemProvider',
          debugGetCreateSourceHash:
              const bool.fromEnvironment('dart.vm.product')
                  ? null
                  : _$currentStockItemHash,
          dependencies: CurrentStockItemFamily._dependencies,
          allTransitiveDependencies:
              CurrentStockItemFamily._allTransitiveDependencies,
          itemId: itemId,
        );

  CurrentStockItemProvider._internal(
    super._createNotifier, {
    required super.name,
    required super.dependencies,
    required super.allTransitiveDependencies,
    required super.debugGetCreateSourceHash,
    required super.from,
    required this.itemId,
  }) : super.internal();

  final String itemId;

  @override
  Override overrideWith(
    FutureOr<StockItemEntity?> Function(CurrentStockItemRef provider) create,
  ) {
    return ProviderOverride(
      origin: this,
      override: CurrentStockItemProvider._internal(
        (ref) => create(ref as CurrentStockItemRef),
        from: from,
        name: null,
        dependencies: null,
        allTransitiveDependencies: null,
        debugGetCreateSourceHash: null,
        itemId: itemId,
      ),
    );
  }

  @override
  AutoDisposeFutureProviderElement<StockItemEntity?> createElement() {
    return _CurrentStockItemProviderElement(this);
  }

  @override
  bool operator ==(Object other) {
    return other is CurrentStockItemProvider && other.itemId == itemId;
  }

  @override
  int get hashCode {
    var hash = _SystemHash.combine(0, runtimeType.hashCode);
    hash = _SystemHash.combine(hash, itemId.hashCode);

    return _SystemHash.finish(hash);
  }
}

@Deprecated('Will be removed in 3.0. Use Ref instead')
// ignore: unused_element
mixin CurrentStockItemRef on AutoDisposeFutureProviderRef<StockItemEntity?> {
  /// The parameter `itemId` of this provider.
  String get itemId;
}

class _CurrentStockItemProviderElement
    extends AutoDisposeFutureProviderElement<StockItemEntity?>
    with CurrentStockItemRef {
  _CurrentStockItemProviderElement(super.provider);

  @override
  String get itemId => (origin as CurrentStockItemProvider).itemId;
}

String _$stockItemMovementsHash() =>
    r'f78273c742046dc998c6cb9de3166ad877c6c78f';

abstract class _$StockItemMovements
    extends BuildlessAutoDisposeAsyncNotifier<List<StockMovementEntity>> {
  late final String itemId;

  FutureOr<List<StockMovementEntity>> build(
    String itemId,
  );
}

/// See also [StockItemMovements].
@ProviderFor(StockItemMovements)
const stockItemMovementsProvider = StockItemMovementsFamily();

/// See also [StockItemMovements].
class StockItemMovementsFamily
    extends Family<AsyncValue<List<StockMovementEntity>>> {
  /// See also [StockItemMovements].
  const StockItemMovementsFamily();

  /// See also [StockItemMovements].
  StockItemMovementsProvider call(
    String itemId,
  ) {
    return StockItemMovementsProvider(
      itemId,
    );
  }

  @override
  StockItemMovementsProvider getProviderOverride(
    covariant StockItemMovementsProvider provider,
  ) {
    return call(
      provider.itemId,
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
  String? get name => r'stockItemMovementsProvider';
}

/// See also [StockItemMovements].
class StockItemMovementsProvider extends AutoDisposeAsyncNotifierProviderImpl<
    StockItemMovements, List<StockMovementEntity>> {
  /// See also [StockItemMovements].
  StockItemMovementsProvider(
    String itemId,
  ) : this._internal(
          () => StockItemMovements()..itemId = itemId,
          from: stockItemMovementsProvider,
          name: r'stockItemMovementsProvider',
          debugGetCreateSourceHash:
              const bool.fromEnvironment('dart.vm.product')
                  ? null
                  : _$stockItemMovementsHash,
          dependencies: StockItemMovementsFamily._dependencies,
          allTransitiveDependencies:
              StockItemMovementsFamily._allTransitiveDependencies,
          itemId: itemId,
        );

  StockItemMovementsProvider._internal(
    super._createNotifier, {
    required super.name,
    required super.dependencies,
    required super.allTransitiveDependencies,
    required super.debugGetCreateSourceHash,
    required super.from,
    required this.itemId,
  }) : super.internal();

  final String itemId;

  @override
  FutureOr<List<StockMovementEntity>> runNotifierBuild(
    covariant StockItemMovements notifier,
  ) {
    return notifier.build(
      itemId,
    );
  }

  @override
  Override overrideWith(StockItemMovements Function() create) {
    return ProviderOverride(
      origin: this,
      override: StockItemMovementsProvider._internal(
        () => create()..itemId = itemId,
        from: from,
        name: null,
        dependencies: null,
        allTransitiveDependencies: null,
        debugGetCreateSourceHash: null,
        itemId: itemId,
      ),
    );
  }

  @override
  AutoDisposeAsyncNotifierProviderElement<StockItemMovements,
      List<StockMovementEntity>> createElement() {
    return _StockItemMovementsProviderElement(this);
  }

  @override
  bool operator ==(Object other) {
    return other is StockItemMovementsProvider && other.itemId == itemId;
  }

  @override
  int get hashCode {
    var hash = _SystemHash.combine(0, runtimeType.hashCode);
    hash = _SystemHash.combine(hash, itemId.hashCode);

    return _SystemHash.finish(hash);
  }
}

@Deprecated('Will be removed in 3.0. Use Ref instead')
// ignore: unused_element
mixin StockItemMovementsRef
    on AutoDisposeAsyncNotifierProviderRef<List<StockMovementEntity>> {
  /// The parameter `itemId` of this provider.
  String get itemId;
}

class _StockItemMovementsProviderElement
    extends AutoDisposeAsyncNotifierProviderElement<StockItemMovements,
        List<StockMovementEntity>> with StockItemMovementsRef {
  _StockItemMovementsProviderElement(super.provider);

  @override
  String get itemId => (origin as StockItemMovementsProvider).itemId;
}
// ignore_for_file: type=lint
// ignore_for_file: subtype_of_sealed_class, invalid_use_of_internal_member, invalid_use_of_visible_for_testing_member, deprecated_member_use_from_same_package
