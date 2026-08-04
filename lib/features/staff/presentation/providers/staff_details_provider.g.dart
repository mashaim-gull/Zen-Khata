// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'staff_details_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

String _$staffMemberDetailsHash() =>
    r'24954a997df07f975777954ac7c8106e58d8d2fd';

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

/// See also [staffMemberDetails].
@ProviderFor(staffMemberDetails)
const staffMemberDetailsProvider = StaffMemberDetailsFamily();

/// See also [staffMemberDetails].
class StaffMemberDetailsFamily extends Family<AsyncValue<StaffMemberEntity?>> {
  /// See also [staffMemberDetails].
  const StaffMemberDetailsFamily();

  /// See also [staffMemberDetails].
  StaffMemberDetailsProvider call(
    String staffId,
  ) {
    return StaffMemberDetailsProvider(
      staffId,
    );
  }

  @override
  StaffMemberDetailsProvider getProviderOverride(
    covariant StaffMemberDetailsProvider provider,
  ) {
    return call(
      provider.staffId,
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
  String? get name => r'staffMemberDetailsProvider';
}

/// See also [staffMemberDetails].
class StaffMemberDetailsProvider
    extends AutoDisposeFutureProvider<StaffMemberEntity?> {
  /// See also [staffMemberDetails].
  StaffMemberDetailsProvider(
    String staffId,
  ) : this._internal(
          (ref) => staffMemberDetails(
            ref as StaffMemberDetailsRef,
            staffId,
          ),
          from: staffMemberDetailsProvider,
          name: r'staffMemberDetailsProvider',
          debugGetCreateSourceHash:
              const bool.fromEnvironment('dart.vm.product')
                  ? null
                  : _$staffMemberDetailsHash,
          dependencies: StaffMemberDetailsFamily._dependencies,
          allTransitiveDependencies:
              StaffMemberDetailsFamily._allTransitiveDependencies,
          staffId: staffId,
        );

  StaffMemberDetailsProvider._internal(
    super._createNotifier, {
    required super.name,
    required super.dependencies,
    required super.allTransitiveDependencies,
    required super.debugGetCreateSourceHash,
    required super.from,
    required this.staffId,
  }) : super.internal();

  final String staffId;

  @override
  Override overrideWith(
    FutureOr<StaffMemberEntity?> Function(StaffMemberDetailsRef provider)
        create,
  ) {
    return ProviderOverride(
      origin: this,
      override: StaffMemberDetailsProvider._internal(
        (ref) => create(ref as StaffMemberDetailsRef),
        from: from,
        name: null,
        dependencies: null,
        allTransitiveDependencies: null,
        debugGetCreateSourceHash: null,
        staffId: staffId,
      ),
    );
  }

  @override
  AutoDisposeFutureProviderElement<StaffMemberEntity?> createElement() {
    return _StaffMemberDetailsProviderElement(this);
  }

  @override
  bool operator ==(Object other) {
    return other is StaffMemberDetailsProvider && other.staffId == staffId;
  }

  @override
  int get hashCode {
    var hash = _SystemHash.combine(0, runtimeType.hashCode);
    hash = _SystemHash.combine(hash, staffId.hashCode);

    return _SystemHash.finish(hash);
  }
}

@Deprecated('Will be removed in 3.0. Use Ref instead')
// ignore: unused_element
mixin StaffMemberDetailsRef
    on AutoDisposeFutureProviderRef<StaffMemberEntity?> {
  /// The parameter `staffId` of this provider.
  String get staffId;
}

class _StaffMemberDetailsProviderElement
    extends AutoDisposeFutureProviderElement<StaffMemberEntity?>
    with StaffMemberDetailsRef {
  _StaffMemberDetailsProviderElement(super.provider);

  @override
  String get staffId => (origin as StaffMemberDetailsProvider).staffId;
}

String _$staffAttendanceLogHash() =>
    r'c03a6c124377073ffc2ead41879d43b88362aa97';

abstract class _$StaffAttendanceLog
    extends BuildlessAutoDisposeAsyncNotifier<List<AttendanceEntity>> {
  late final String staffId;

  FutureOr<List<AttendanceEntity>> build(
    String staffId,
  );
}

/// See also [StaffAttendanceLog].
@ProviderFor(StaffAttendanceLog)
const staffAttendanceLogProvider = StaffAttendanceLogFamily();

/// See also [StaffAttendanceLog].
class StaffAttendanceLogFamily
    extends Family<AsyncValue<List<AttendanceEntity>>> {
  /// See also [StaffAttendanceLog].
  const StaffAttendanceLogFamily();

  /// See also [StaffAttendanceLog].
  StaffAttendanceLogProvider call(
    String staffId,
  ) {
    return StaffAttendanceLogProvider(
      staffId,
    );
  }

  @override
  StaffAttendanceLogProvider getProviderOverride(
    covariant StaffAttendanceLogProvider provider,
  ) {
    return call(
      provider.staffId,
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
  String? get name => r'staffAttendanceLogProvider';
}

/// See also [StaffAttendanceLog].
class StaffAttendanceLogProvider extends AutoDisposeAsyncNotifierProviderImpl<
    StaffAttendanceLog, List<AttendanceEntity>> {
  /// See also [StaffAttendanceLog].
  StaffAttendanceLogProvider(
    String staffId,
  ) : this._internal(
          () => StaffAttendanceLog()..staffId = staffId,
          from: staffAttendanceLogProvider,
          name: r'staffAttendanceLogProvider',
          debugGetCreateSourceHash:
              const bool.fromEnvironment('dart.vm.product')
                  ? null
                  : _$staffAttendanceLogHash,
          dependencies: StaffAttendanceLogFamily._dependencies,
          allTransitiveDependencies:
              StaffAttendanceLogFamily._allTransitiveDependencies,
          staffId: staffId,
        );

  StaffAttendanceLogProvider._internal(
    super._createNotifier, {
    required super.name,
    required super.dependencies,
    required super.allTransitiveDependencies,
    required super.debugGetCreateSourceHash,
    required super.from,
    required this.staffId,
  }) : super.internal();

  final String staffId;

  @override
  FutureOr<List<AttendanceEntity>> runNotifierBuild(
    covariant StaffAttendanceLog notifier,
  ) {
    return notifier.build(
      staffId,
    );
  }

  @override
  Override overrideWith(StaffAttendanceLog Function() create) {
    return ProviderOverride(
      origin: this,
      override: StaffAttendanceLogProvider._internal(
        () => create()..staffId = staffId,
        from: from,
        name: null,
        dependencies: null,
        allTransitiveDependencies: null,
        debugGetCreateSourceHash: null,
        staffId: staffId,
      ),
    );
  }

  @override
  AutoDisposeAsyncNotifierProviderElement<StaffAttendanceLog,
      List<AttendanceEntity>> createElement() {
    return _StaffAttendanceLogProviderElement(this);
  }

  @override
  bool operator ==(Object other) {
    return other is StaffAttendanceLogProvider && other.staffId == staffId;
  }

  @override
  int get hashCode {
    var hash = _SystemHash.combine(0, runtimeType.hashCode);
    hash = _SystemHash.combine(hash, staffId.hashCode);

    return _SystemHash.finish(hash);
  }
}

@Deprecated('Will be removed in 3.0. Use Ref instead')
// ignore: unused_element
mixin StaffAttendanceLogRef
    on AutoDisposeAsyncNotifierProviderRef<List<AttendanceEntity>> {
  /// The parameter `staffId` of this provider.
  String get staffId;
}

class _StaffAttendanceLogProviderElement
    extends AutoDisposeAsyncNotifierProviderElement<StaffAttendanceLog,
        List<AttendanceEntity>> with StaffAttendanceLogRef {
  _StaffAttendanceLogProviderElement(super.provider);

  @override
  String get staffId => (origin as StaffAttendanceLogProvider).staffId;
}

String _$staffSalaryAdvancesHash() =>
    r'ef410dbc372a08486ad0f0593e13b214e75fa19a';

abstract class _$StaffSalaryAdvances
    extends BuildlessAutoDisposeAsyncNotifier<List<SalaryAdvanceEntity>> {
  late final String staffId;

  FutureOr<List<SalaryAdvanceEntity>> build(
    String staffId,
  );
}

/// See also [StaffSalaryAdvances].
@ProviderFor(StaffSalaryAdvances)
const staffSalaryAdvancesProvider = StaffSalaryAdvancesFamily();

/// See also [StaffSalaryAdvances].
class StaffSalaryAdvancesFamily
    extends Family<AsyncValue<List<SalaryAdvanceEntity>>> {
  /// See also [StaffSalaryAdvances].
  const StaffSalaryAdvancesFamily();

  /// See also [StaffSalaryAdvances].
  StaffSalaryAdvancesProvider call(
    String staffId,
  ) {
    return StaffSalaryAdvancesProvider(
      staffId,
    );
  }

  @override
  StaffSalaryAdvancesProvider getProviderOverride(
    covariant StaffSalaryAdvancesProvider provider,
  ) {
    return call(
      provider.staffId,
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
  String? get name => r'staffSalaryAdvancesProvider';
}

/// See also [StaffSalaryAdvances].
class StaffSalaryAdvancesProvider extends AutoDisposeAsyncNotifierProviderImpl<
    StaffSalaryAdvances, List<SalaryAdvanceEntity>> {
  /// See also [StaffSalaryAdvances].
  StaffSalaryAdvancesProvider(
    String staffId,
  ) : this._internal(
          () => StaffSalaryAdvances()..staffId = staffId,
          from: staffSalaryAdvancesProvider,
          name: r'staffSalaryAdvancesProvider',
          debugGetCreateSourceHash:
              const bool.fromEnvironment('dart.vm.product')
                  ? null
                  : _$staffSalaryAdvancesHash,
          dependencies: StaffSalaryAdvancesFamily._dependencies,
          allTransitiveDependencies:
              StaffSalaryAdvancesFamily._allTransitiveDependencies,
          staffId: staffId,
        );

  StaffSalaryAdvancesProvider._internal(
    super._createNotifier, {
    required super.name,
    required super.dependencies,
    required super.allTransitiveDependencies,
    required super.debugGetCreateSourceHash,
    required super.from,
    required this.staffId,
  }) : super.internal();

  final String staffId;

  @override
  FutureOr<List<SalaryAdvanceEntity>> runNotifierBuild(
    covariant StaffSalaryAdvances notifier,
  ) {
    return notifier.build(
      staffId,
    );
  }

  @override
  Override overrideWith(StaffSalaryAdvances Function() create) {
    return ProviderOverride(
      origin: this,
      override: StaffSalaryAdvancesProvider._internal(
        () => create()..staffId = staffId,
        from: from,
        name: null,
        dependencies: null,
        allTransitiveDependencies: null,
        debugGetCreateSourceHash: null,
        staffId: staffId,
      ),
    );
  }

  @override
  AutoDisposeAsyncNotifierProviderElement<StaffSalaryAdvances,
      List<SalaryAdvanceEntity>> createElement() {
    return _StaffSalaryAdvancesProviderElement(this);
  }

  @override
  bool operator ==(Object other) {
    return other is StaffSalaryAdvancesProvider && other.staffId == staffId;
  }

  @override
  int get hashCode {
    var hash = _SystemHash.combine(0, runtimeType.hashCode);
    hash = _SystemHash.combine(hash, staffId.hashCode);

    return _SystemHash.finish(hash);
  }
}

@Deprecated('Will be removed in 3.0. Use Ref instead')
// ignore: unused_element
mixin StaffSalaryAdvancesRef
    on AutoDisposeAsyncNotifierProviderRef<List<SalaryAdvanceEntity>> {
  /// The parameter `staffId` of this provider.
  String get staffId;
}

class _StaffSalaryAdvancesProviderElement
    extends AutoDisposeAsyncNotifierProviderElement<StaffSalaryAdvances,
        List<SalaryAdvanceEntity>> with StaffSalaryAdvancesRef {
  _StaffSalaryAdvancesProviderElement(super.provider);

  @override
  String get staffId => (origin as StaffSalaryAdvancesProvider).staffId;
}

String _$staffSalaryRunsHash() => r'8e3799dbef8d56f27899358c10784e23dce835bb';

abstract class _$StaffSalaryRuns
    extends BuildlessAutoDisposeAsyncNotifier<List<SalaryRunEntity>> {
  late final String staffId;

  FutureOr<List<SalaryRunEntity>> build(
    String staffId,
  );
}

/// See also [StaffSalaryRuns].
@ProviderFor(StaffSalaryRuns)
const staffSalaryRunsProvider = StaffSalaryRunsFamily();

/// See also [StaffSalaryRuns].
class StaffSalaryRunsFamily extends Family<AsyncValue<List<SalaryRunEntity>>> {
  /// See also [StaffSalaryRuns].
  const StaffSalaryRunsFamily();

  /// See also [StaffSalaryRuns].
  StaffSalaryRunsProvider call(
    String staffId,
  ) {
    return StaffSalaryRunsProvider(
      staffId,
    );
  }

  @override
  StaffSalaryRunsProvider getProviderOverride(
    covariant StaffSalaryRunsProvider provider,
  ) {
    return call(
      provider.staffId,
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
  String? get name => r'staffSalaryRunsProvider';
}

/// See also [StaffSalaryRuns].
class StaffSalaryRunsProvider extends AutoDisposeAsyncNotifierProviderImpl<
    StaffSalaryRuns, List<SalaryRunEntity>> {
  /// See also [StaffSalaryRuns].
  StaffSalaryRunsProvider(
    String staffId,
  ) : this._internal(
          () => StaffSalaryRuns()..staffId = staffId,
          from: staffSalaryRunsProvider,
          name: r'staffSalaryRunsProvider',
          debugGetCreateSourceHash:
              const bool.fromEnvironment('dart.vm.product')
                  ? null
                  : _$staffSalaryRunsHash,
          dependencies: StaffSalaryRunsFamily._dependencies,
          allTransitiveDependencies:
              StaffSalaryRunsFamily._allTransitiveDependencies,
          staffId: staffId,
        );

  StaffSalaryRunsProvider._internal(
    super._createNotifier, {
    required super.name,
    required super.dependencies,
    required super.allTransitiveDependencies,
    required super.debugGetCreateSourceHash,
    required super.from,
    required this.staffId,
  }) : super.internal();

  final String staffId;

  @override
  FutureOr<List<SalaryRunEntity>> runNotifierBuild(
    covariant StaffSalaryRuns notifier,
  ) {
    return notifier.build(
      staffId,
    );
  }

  @override
  Override overrideWith(StaffSalaryRuns Function() create) {
    return ProviderOverride(
      origin: this,
      override: StaffSalaryRunsProvider._internal(
        () => create()..staffId = staffId,
        from: from,
        name: null,
        dependencies: null,
        allTransitiveDependencies: null,
        debugGetCreateSourceHash: null,
        staffId: staffId,
      ),
    );
  }

  @override
  AutoDisposeAsyncNotifierProviderElement<StaffSalaryRuns,
      List<SalaryRunEntity>> createElement() {
    return _StaffSalaryRunsProviderElement(this);
  }

  @override
  bool operator ==(Object other) {
    return other is StaffSalaryRunsProvider && other.staffId == staffId;
  }

  @override
  int get hashCode {
    var hash = _SystemHash.combine(0, runtimeType.hashCode);
    hash = _SystemHash.combine(hash, staffId.hashCode);

    return _SystemHash.finish(hash);
  }
}

@Deprecated('Will be removed in 3.0. Use Ref instead')
// ignore: unused_element
mixin StaffSalaryRunsRef
    on AutoDisposeAsyncNotifierProviderRef<List<SalaryRunEntity>> {
  /// The parameter `staffId` of this provider.
  String get staffId;
}

class _StaffSalaryRunsProviderElement
    extends AutoDisposeAsyncNotifierProviderElement<StaffSalaryRuns,
        List<SalaryRunEntity>> with StaffSalaryRunsRef {
  _StaffSalaryRunsProviderElement(super.provider);

  @override
  String get staffId => (origin as StaffSalaryRunsProvider).staffId;
}
// ignore_for_file: type=lint
// ignore_for_file: subtype_of_sealed_class, invalid_use_of_internal_member, invalid_use_of_visible_for_testing_member, deprecated_member_use_from_same_package
