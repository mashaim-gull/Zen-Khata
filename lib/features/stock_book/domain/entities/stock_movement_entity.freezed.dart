// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'stock_movement_entity.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

/// @nodoc
mixin _$StockMovementEntity {
  String get id => throw _privateConstructorUsedError;
  String get businessId => throw _privateConstructorUsedError;
  String get itemId => throw _privateConstructorUsedError;
  String get type => throw _privateConstructorUsedError; // 'in' | 'out'
  double get quantity => throw _privateConstructorUsedError;
  String? get description => throw _privateConstructorUsedError;
  String get source => throw _privateConstructorUsedError;
  DateTime get entryDate => throw _privateConstructorUsedError;
  DateTime get createdAt => throw _privateConstructorUsedError;
  bool get isDeleted => throw _privateConstructorUsedError;

  /// Create a copy of StockMovementEntity
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $StockMovementEntityCopyWith<StockMovementEntity> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $StockMovementEntityCopyWith<$Res> {
  factory $StockMovementEntityCopyWith(
          StockMovementEntity value, $Res Function(StockMovementEntity) then) =
      _$StockMovementEntityCopyWithImpl<$Res, StockMovementEntity>;
  @useResult
  $Res call(
      {String id,
      String businessId,
      String itemId,
      String type,
      double quantity,
      String? description,
      String source,
      DateTime entryDate,
      DateTime createdAt,
      bool isDeleted});
}

/// @nodoc
class _$StockMovementEntityCopyWithImpl<$Res, $Val extends StockMovementEntity>
    implements $StockMovementEntityCopyWith<$Res> {
  _$StockMovementEntityCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of StockMovementEntity
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? businessId = null,
    Object? itemId = null,
    Object? type = null,
    Object? quantity = null,
    Object? description = freezed,
    Object? source = null,
    Object? entryDate = null,
    Object? createdAt = null,
    Object? isDeleted = null,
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
      itemId: null == itemId
          ? _value.itemId
          : itemId // ignore: cast_nullable_to_non_nullable
              as String,
      type: null == type
          ? _value.type
          : type // ignore: cast_nullable_to_non_nullable
              as String,
      quantity: null == quantity
          ? _value.quantity
          : quantity // ignore: cast_nullable_to_non_nullable
              as double,
      description: freezed == description
          ? _value.description
          : description // ignore: cast_nullable_to_non_nullable
              as String?,
      source: null == source
          ? _value.source
          : source // ignore: cast_nullable_to_non_nullable
              as String,
      entryDate: null == entryDate
          ? _value.entryDate
          : entryDate // ignore: cast_nullable_to_non_nullable
              as DateTime,
      createdAt: null == createdAt
          ? _value.createdAt
          : createdAt // ignore: cast_nullable_to_non_nullable
              as DateTime,
      isDeleted: null == isDeleted
          ? _value.isDeleted
          : isDeleted // ignore: cast_nullable_to_non_nullable
              as bool,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$StockMovementEntityImplCopyWith<$Res>
    implements $StockMovementEntityCopyWith<$Res> {
  factory _$$StockMovementEntityImplCopyWith(_$StockMovementEntityImpl value,
          $Res Function(_$StockMovementEntityImpl) then) =
      __$$StockMovementEntityImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {String id,
      String businessId,
      String itemId,
      String type,
      double quantity,
      String? description,
      String source,
      DateTime entryDate,
      DateTime createdAt,
      bool isDeleted});
}

/// @nodoc
class __$$StockMovementEntityImplCopyWithImpl<$Res>
    extends _$StockMovementEntityCopyWithImpl<$Res, _$StockMovementEntityImpl>
    implements _$$StockMovementEntityImplCopyWith<$Res> {
  __$$StockMovementEntityImplCopyWithImpl(_$StockMovementEntityImpl _value,
      $Res Function(_$StockMovementEntityImpl) _then)
      : super(_value, _then);

  /// Create a copy of StockMovementEntity
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? businessId = null,
    Object? itemId = null,
    Object? type = null,
    Object? quantity = null,
    Object? description = freezed,
    Object? source = null,
    Object? entryDate = null,
    Object? createdAt = null,
    Object? isDeleted = null,
  }) {
    return _then(_$StockMovementEntityImpl(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      businessId: null == businessId
          ? _value.businessId
          : businessId // ignore: cast_nullable_to_non_nullable
              as String,
      itemId: null == itemId
          ? _value.itemId
          : itemId // ignore: cast_nullable_to_non_nullable
              as String,
      type: null == type
          ? _value.type
          : type // ignore: cast_nullable_to_non_nullable
              as String,
      quantity: null == quantity
          ? _value.quantity
          : quantity // ignore: cast_nullable_to_non_nullable
              as double,
      description: freezed == description
          ? _value.description
          : description // ignore: cast_nullable_to_non_nullable
              as String?,
      source: null == source
          ? _value.source
          : source // ignore: cast_nullable_to_non_nullable
              as String,
      entryDate: null == entryDate
          ? _value.entryDate
          : entryDate // ignore: cast_nullable_to_non_nullable
              as DateTime,
      createdAt: null == createdAt
          ? _value.createdAt
          : createdAt // ignore: cast_nullable_to_non_nullable
              as DateTime,
      isDeleted: null == isDeleted
          ? _value.isDeleted
          : isDeleted // ignore: cast_nullable_to_non_nullable
              as bool,
    ));
  }
}

/// @nodoc

class _$StockMovementEntityImpl implements _StockMovementEntity {
  const _$StockMovementEntityImpl(
      {required this.id,
      required this.businessId,
      required this.itemId,
      required this.type,
      required this.quantity,
      this.description,
      required this.source,
      required this.entryDate,
      required this.createdAt,
      required this.isDeleted});

  @override
  final String id;
  @override
  final String businessId;
  @override
  final String itemId;
  @override
  final String type;
// 'in' | 'out'
  @override
  final double quantity;
  @override
  final String? description;
  @override
  final String source;
  @override
  final DateTime entryDate;
  @override
  final DateTime createdAt;
  @override
  final bool isDeleted;

  @override
  String toString() {
    return 'StockMovementEntity(id: $id, businessId: $businessId, itemId: $itemId, type: $type, quantity: $quantity, description: $description, source: $source, entryDate: $entryDate, createdAt: $createdAt, isDeleted: $isDeleted)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$StockMovementEntityImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.businessId, businessId) ||
                other.businessId == businessId) &&
            (identical(other.itemId, itemId) || other.itemId == itemId) &&
            (identical(other.type, type) || other.type == type) &&
            (identical(other.quantity, quantity) ||
                other.quantity == quantity) &&
            (identical(other.description, description) ||
                other.description == description) &&
            (identical(other.source, source) || other.source == source) &&
            (identical(other.entryDate, entryDate) ||
                other.entryDate == entryDate) &&
            (identical(other.createdAt, createdAt) ||
                other.createdAt == createdAt) &&
            (identical(other.isDeleted, isDeleted) ||
                other.isDeleted == isDeleted));
  }

  @override
  int get hashCode => Object.hash(runtimeType, id, businessId, itemId, type,
      quantity, description, source, entryDate, createdAt, isDeleted);

  /// Create a copy of StockMovementEntity
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$StockMovementEntityImplCopyWith<_$StockMovementEntityImpl> get copyWith =>
      __$$StockMovementEntityImplCopyWithImpl<_$StockMovementEntityImpl>(
          this, _$identity);
}

abstract class _StockMovementEntity implements StockMovementEntity {
  const factory _StockMovementEntity(
      {required final String id,
      required final String businessId,
      required final String itemId,
      required final String type,
      required final double quantity,
      final String? description,
      required final String source,
      required final DateTime entryDate,
      required final DateTime createdAt,
      required final bool isDeleted}) = _$StockMovementEntityImpl;

  @override
  String get id;
  @override
  String get businessId;
  @override
  String get itemId;
  @override
  String get type; // 'in' | 'out'
  @override
  double get quantity;
  @override
  String? get description;
  @override
  String get source;
  @override
  DateTime get entryDate;
  @override
  DateTime get createdAt;
  @override
  bool get isDeleted;

  /// Create a copy of StockMovementEntity
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$StockMovementEntityImplCopyWith<_$StockMovementEntityImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
