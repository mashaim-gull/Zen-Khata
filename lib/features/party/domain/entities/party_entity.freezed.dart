// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'party_entity.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

/// @nodoc
mixin _$PartyEntity {
  String get id => throw _privateConstructorUsedError;
  String get businessId => throw _privateConstructorUsedError;
  String get type => throw _privateConstructorUsedError;
  String get name => throw _privateConstructorUsedError;
  String? get phone => throw _privateConstructorUsedError;
  double get openingBalance => throw _privateConstructorUsedError;
  double get balance => throw _privateConstructorUsedError;
  bool get isArchived => throw _privateConstructorUsedError;
  DateTime get createdAt => throw _privateConstructorUsedError;

  /// Create a copy of PartyEntity
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $PartyEntityCopyWith<PartyEntity> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $PartyEntityCopyWith<$Res> {
  factory $PartyEntityCopyWith(
          PartyEntity value, $Res Function(PartyEntity) then) =
      _$PartyEntityCopyWithImpl<$Res, PartyEntity>;
  @useResult
  $Res call(
      {String id,
      String businessId,
      String type,
      String name,
      String? phone,
      double openingBalance,
      double balance,
      bool isArchived,
      DateTime createdAt});
}

/// @nodoc
class _$PartyEntityCopyWithImpl<$Res, $Val extends PartyEntity>
    implements $PartyEntityCopyWith<$Res> {
  _$PartyEntityCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of PartyEntity
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? businessId = null,
    Object? type = null,
    Object? name = null,
    Object? phone = freezed,
    Object? openingBalance = null,
    Object? balance = null,
    Object? isArchived = null,
    Object? createdAt = null,
  }) {
    return _then(_value.copyWith(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      businessId: null == businessId
          ? _value.businessId
          : businessId // ignore: cast_nullable_to_non_nullable
              as String,
      type: null == type
          ? _value.type
          : type // ignore: cast_nullable_to_non_nullable
              as String,
      name: null == name
          ? _value.name
          : name // ignore: cast_nullable_to_non_nullable
              as String,
      phone: freezed == phone
          ? _value.phone
          : phone // ignore: cast_nullable_to_non_nullable
              as String?,
      openingBalance: null == openingBalance
          ? _value.openingBalance
          : openingBalance // ignore: cast_nullable_to_non_nullable
              as double,
      balance: null == balance
          ? _value.balance
          : balance // ignore: cast_nullable_to_non_nullable
              as double,
      isArchived: null == isArchived
          ? _value.isArchived
          : isArchived // ignore: cast_nullable_to_non_nullable
              as bool,
      createdAt: null == createdAt
          ? _value.createdAt
          : createdAt // ignore: cast_nullable_to_non_nullable
              as DateTime,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$PartyEntityImplCopyWith<$Res>
    implements $PartyEntityCopyWith<$Res> {
  factory _$$PartyEntityImplCopyWith(
          _$PartyEntityImpl value, $Res Function(_$PartyEntityImpl) then) =
      __$$PartyEntityImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {String id,
      String businessId,
      String type,
      String name,
      String? phone,
      double openingBalance,
      double balance,
      bool isArchived,
      DateTime createdAt});
}

/// @nodoc
class __$$PartyEntityImplCopyWithImpl<$Res>
    extends _$PartyEntityCopyWithImpl<$Res, _$PartyEntityImpl>
    implements _$$PartyEntityImplCopyWith<$Res> {
  __$$PartyEntityImplCopyWithImpl(
      _$PartyEntityImpl _value, $Res Function(_$PartyEntityImpl) _then)
      : super(_value, _then);

  /// Create a copy of PartyEntity
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? businessId = null,
    Object? type = null,
    Object? name = null,
    Object? phone = freezed,
    Object? openingBalance = null,
    Object? balance = null,
    Object? isArchived = null,
    Object? createdAt = null,
  }) {
    return _then(_$PartyEntityImpl(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      businessId: null == businessId
          ? _value.businessId
          : businessId // ignore: cast_nullable_to_non_nullable
              as String,
      type: null == type
          ? _value.type
          : type // ignore: cast_nullable_to_non_nullable
              as String,
      name: null == name
          ? _value.name
          : name // ignore: cast_nullable_to_non_nullable
              as String,
      phone: freezed == phone
          ? _value.phone
          : phone // ignore: cast_nullable_to_non_nullable
              as String?,
      openingBalance: null == openingBalance
          ? _value.openingBalance
          : openingBalance // ignore: cast_nullable_to_non_nullable
              as double,
      balance: null == balance
          ? _value.balance
          : balance // ignore: cast_nullable_to_non_nullable
              as double,
      isArchived: null == isArchived
          ? _value.isArchived
          : isArchived // ignore: cast_nullable_to_non_nullable
              as bool,
      createdAt: null == createdAt
          ? _value.createdAt
          : createdAt // ignore: cast_nullable_to_non_nullable
              as DateTime,
    ));
  }
}

/// @nodoc

class _$PartyEntityImpl implements _PartyEntity {
  const _$PartyEntityImpl(
      {required this.id,
      required this.businessId,
      required this.type,
      required this.name,
      this.phone,
      required this.openingBalance,
      required this.balance,
      required this.isArchived,
      required this.createdAt});

  @override
  final String id;
  @override
  final String businessId;
  @override
  final String type;
  @override
  final String name;
  @override
  final String? phone;
  @override
  final double openingBalance;
  @override
  final double balance;
  @override
  final bool isArchived;
  @override
  final DateTime createdAt;

  @override
  String toString() {
    return 'PartyEntity(id: $id, businessId: $businessId, type: $type, name: $name, phone: $phone, openingBalance: $openingBalance, balance: $balance, isArchived: $isArchived, createdAt: $createdAt)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$PartyEntityImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.businessId, businessId) ||
                other.businessId == businessId) &&
            (identical(other.type, type) || other.type == type) &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.phone, phone) || other.phone == phone) &&
            (identical(other.openingBalance, openingBalance) ||
                other.openingBalance == openingBalance) &&
            (identical(other.balance, balance) || other.balance == balance) &&
            (identical(other.isArchived, isArchived) ||
                other.isArchived == isArchived) &&
            (identical(other.createdAt, createdAt) ||
                other.createdAt == createdAt));
  }

  @override
  int get hashCode => Object.hash(runtimeType, id, businessId, type, name,
      phone, openingBalance, balance, isArchived, createdAt);

  /// Create a copy of PartyEntity
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$PartyEntityImplCopyWith<_$PartyEntityImpl> get copyWith =>
      __$$PartyEntityImplCopyWithImpl<_$PartyEntityImpl>(this, _$identity);
}

abstract class _PartyEntity implements PartyEntity {
  const factory _PartyEntity(
      {required final String id,
      required final String businessId,
      required final String type,
      required final String name,
      final String? phone,
      required final double openingBalance,
      required final double balance,
      required final bool isArchived,
      required final DateTime createdAt}) = _$PartyEntityImpl;

  @override
  String get id;
  @override
  String get businessId;
  @override
  String get type;
  @override
  String get name;
  @override
  String? get phone;
  @override
  double get openingBalance;
  @override
  double get balance;
  @override
  bool get isArchived;
  @override
  DateTime get createdAt;

  /// Create a copy of PartyEntity
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$PartyEntityImplCopyWith<_$PartyEntityImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
