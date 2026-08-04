// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'party_ledger_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

String _$currentPartyHash() => r'd10f3611c32531fd14a52ea3760ac51b19e76228';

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

/// See also [currentParty].
@ProviderFor(currentParty)
const currentPartyProvider = CurrentPartyFamily();

/// See also [currentParty].
class CurrentPartyFamily extends Family<AsyncValue<PartyEntity?>> {
  /// See also [currentParty].
  const CurrentPartyFamily();

  /// See also [currentParty].
  CurrentPartyProvider call(
    String partyId,
  ) {
    return CurrentPartyProvider(
      partyId,
    );
  }

  @override
  CurrentPartyProvider getProviderOverride(
    covariant CurrentPartyProvider provider,
  ) {
    return call(
      provider.partyId,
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
  String? get name => r'currentPartyProvider';
}

/// See also [currentParty].
class CurrentPartyProvider extends AutoDisposeFutureProvider<PartyEntity?> {
  /// See also [currentParty].
  CurrentPartyProvider(
    String partyId,
  ) : this._internal(
          (ref) => currentParty(
            ref as CurrentPartyRef,
            partyId,
          ),
          from: currentPartyProvider,
          name: r'currentPartyProvider',
          debugGetCreateSourceHash:
              const bool.fromEnvironment('dart.vm.product')
                  ? null
                  : _$currentPartyHash,
          dependencies: CurrentPartyFamily._dependencies,
          allTransitiveDependencies:
              CurrentPartyFamily._allTransitiveDependencies,
          partyId: partyId,
        );

  CurrentPartyProvider._internal(
    super._createNotifier, {
    required super.name,
    required super.dependencies,
    required super.allTransitiveDependencies,
    required super.debugGetCreateSourceHash,
    required super.from,
    required this.partyId,
  }) : super.internal();

  final String partyId;

  @override
  Override overrideWith(
    FutureOr<PartyEntity?> Function(CurrentPartyRef provider) create,
  ) {
    return ProviderOverride(
      origin: this,
      override: CurrentPartyProvider._internal(
        (ref) => create(ref as CurrentPartyRef),
        from: from,
        name: null,
        dependencies: null,
        allTransitiveDependencies: null,
        debugGetCreateSourceHash: null,
        partyId: partyId,
      ),
    );
  }

  @override
  AutoDisposeFutureProviderElement<PartyEntity?> createElement() {
    return _CurrentPartyProviderElement(this);
  }

  @override
  bool operator ==(Object other) {
    return other is CurrentPartyProvider && other.partyId == partyId;
  }

  @override
  int get hashCode {
    var hash = _SystemHash.combine(0, runtimeType.hashCode);
    hash = _SystemHash.combine(hash, partyId.hashCode);

    return _SystemHash.finish(hash);
  }
}

@Deprecated('Will be removed in 3.0. Use Ref instead')
// ignore: unused_element
mixin CurrentPartyRef on AutoDisposeFutureProviderRef<PartyEntity?> {
  /// The parameter `partyId` of this provider.
  String get partyId;
}

class _CurrentPartyProviderElement
    extends AutoDisposeFutureProviderElement<PartyEntity?>
    with CurrentPartyRef {
  _CurrentPartyProviderElement(super.provider);

  @override
  String get partyId => (origin as CurrentPartyProvider).partyId;
}

String _$partyLedgerHash() => r'f405dbfb289b07be9dac6a44337208230fd38761';

abstract class _$PartyLedger
    extends BuildlessAutoDisposeAsyncNotifier<List<TransactionEntity>> {
  late final String partyId;

  FutureOr<List<TransactionEntity>> build(
    String partyId,
  );
}

/// See also [PartyLedger].
@ProviderFor(PartyLedger)
const partyLedgerProvider = PartyLedgerFamily();

/// See also [PartyLedger].
class PartyLedgerFamily extends Family<AsyncValue<List<TransactionEntity>>> {
  /// See also [PartyLedger].
  const PartyLedgerFamily();

  /// See also [PartyLedger].
  PartyLedgerProvider call(
    String partyId,
  ) {
    return PartyLedgerProvider(
      partyId,
    );
  }

  @override
  PartyLedgerProvider getProviderOverride(
    covariant PartyLedgerProvider provider,
  ) {
    return call(
      provider.partyId,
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
  String? get name => r'partyLedgerProvider';
}

/// See also [PartyLedger].
class PartyLedgerProvider extends AutoDisposeAsyncNotifierProviderImpl<
    PartyLedger, List<TransactionEntity>> {
  /// See also [PartyLedger].
  PartyLedgerProvider(
    String partyId,
  ) : this._internal(
          () => PartyLedger()..partyId = partyId,
          from: partyLedgerProvider,
          name: r'partyLedgerProvider',
          debugGetCreateSourceHash:
              const bool.fromEnvironment('dart.vm.product')
                  ? null
                  : _$partyLedgerHash,
          dependencies: PartyLedgerFamily._dependencies,
          allTransitiveDependencies:
              PartyLedgerFamily._allTransitiveDependencies,
          partyId: partyId,
        );

  PartyLedgerProvider._internal(
    super._createNotifier, {
    required super.name,
    required super.dependencies,
    required super.allTransitiveDependencies,
    required super.debugGetCreateSourceHash,
    required super.from,
    required this.partyId,
  }) : super.internal();

  final String partyId;

  @override
  FutureOr<List<TransactionEntity>> runNotifierBuild(
    covariant PartyLedger notifier,
  ) {
    return notifier.build(
      partyId,
    );
  }

  @override
  Override overrideWith(PartyLedger Function() create) {
    return ProviderOverride(
      origin: this,
      override: PartyLedgerProvider._internal(
        () => create()..partyId = partyId,
        from: from,
        name: null,
        dependencies: null,
        allTransitiveDependencies: null,
        debugGetCreateSourceHash: null,
        partyId: partyId,
      ),
    );
  }

  @override
  AutoDisposeAsyncNotifierProviderElement<PartyLedger, List<TransactionEntity>>
      createElement() {
    return _PartyLedgerProviderElement(this);
  }

  @override
  bool operator ==(Object other) {
    return other is PartyLedgerProvider && other.partyId == partyId;
  }

  @override
  int get hashCode {
    var hash = _SystemHash.combine(0, runtimeType.hashCode);
    hash = _SystemHash.combine(hash, partyId.hashCode);

    return _SystemHash.finish(hash);
  }
}

@Deprecated('Will be removed in 3.0. Use Ref instead')
// ignore: unused_element
mixin PartyLedgerRef
    on AutoDisposeAsyncNotifierProviderRef<List<TransactionEntity>> {
  /// The parameter `partyId` of this provider.
  String get partyId;
}

class _PartyLedgerProviderElement
    extends AutoDisposeAsyncNotifierProviderElement<PartyLedger,
        List<TransactionEntity>> with PartyLedgerRef {
  _PartyLedgerProviderElement(super.provider);

  @override
  String get partyId => (origin as PartyLedgerProvider).partyId;
}
// ignore_for_file: type=lint
// ignore_for_file: subtype_of_sealed_class, invalid_use_of_internal_member, invalid_use_of_visible_for_testing_member, deprecated_member_use_from_same_package
