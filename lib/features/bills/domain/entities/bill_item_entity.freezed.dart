// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'bill_item_entity.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

/// @nodoc
mixin _$BillItemEntity {
  String get id => throw _privateConstructorUsedError;
  String get billId => throw _privateConstructorUsedError;
  double get quantity => throw _privateConstructorUsedError;
  String get description => throw _privateConstructorUsedError;
  double get unitPrice => throw _privateConstructorUsedError;

  /// Create a copy of BillItemEntity
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $BillItemEntityCopyWith<BillItemEntity> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $BillItemEntityCopyWith<$Res> {
  factory $BillItemEntityCopyWith(
          BillItemEntity value, $Res Function(BillItemEntity) then) =
      _$BillItemEntityCopyWithImpl<$Res, BillItemEntity>;
  @useResult
  $Res call(
      {String id,
      String billId,
      double quantity,
      String description,
      double unitPrice});
}

/// @nodoc
class _$BillItemEntityCopyWithImpl<$Res, $Val extends BillItemEntity>
    implements $BillItemEntityCopyWith<$Res> {
  _$BillItemEntityCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of BillItemEntity
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? billId = null,
    Object? quantity = null,
    Object? description = null,
    Object? unitPrice = null,
  }) {
    return _then(_value.copyWith(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      billId: null == billId
          ? _value.billId
          : billId // ignore: cast_nullable_to_non_nullable
              as String,
      quantity: null == quantity
          ? _value.quantity
          : quantity // ignore: cast_nullable_to_non_nullable
              as double,
      description: null == description
          ? _value.description
          : description // ignore: cast_nullable_to_non_nullable
              as String,
      unitPrice: null == unitPrice
          ? _value.unitPrice
          : unitPrice // ignore: cast_nullable_to_non_nullable
              as double,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$BillItemEntityImplCopyWith<$Res>
    implements $BillItemEntityCopyWith<$Res> {
  factory _$$BillItemEntityImplCopyWith(_$BillItemEntityImpl value,
          $Res Function(_$BillItemEntityImpl) then) =
      __$$BillItemEntityImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {String id,
      String billId,
      double quantity,
      String description,
      double unitPrice});
}

/// @nodoc
class __$$BillItemEntityImplCopyWithImpl<$Res>
    extends _$BillItemEntityCopyWithImpl<$Res, _$BillItemEntityImpl>
    implements _$$BillItemEntityImplCopyWith<$Res> {
  __$$BillItemEntityImplCopyWithImpl(
      _$BillItemEntityImpl _value, $Res Function(_$BillItemEntityImpl) _then)
      : super(_value, _then);

  /// Create a copy of BillItemEntity
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? billId = null,
    Object? quantity = null,
    Object? description = null,
    Object? unitPrice = null,
  }) {
    return _then(_$BillItemEntityImpl(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      billId: null == billId
          ? _value.billId
          : billId // ignore: cast_nullable_to_non_nullable
              as String,
      quantity: null == quantity
          ? _value.quantity
          : quantity // ignore: cast_nullable_to_non_nullable
              as double,
      description: null == description
          ? _value.description
          : description // ignore: cast_nullable_to_non_nullable
              as String,
      unitPrice: null == unitPrice
          ? _value.unitPrice
          : unitPrice // ignore: cast_nullable_to_non_nullable
              as double,
    ));
  }
}

/// @nodoc

class _$BillItemEntityImpl implements _BillItemEntity {
  const _$BillItemEntityImpl(
      {required this.id,
      required this.billId,
      required this.quantity,
      required this.description,
      required this.unitPrice});

  @override
  final String id;
  @override
  final String billId;
  @override
  final double quantity;
  @override
  final String description;
  @override
  final double unitPrice;

  @override
  String toString() {
    return 'BillItemEntity(id: $id, billId: $billId, quantity: $quantity, description: $description, unitPrice: $unitPrice)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$BillItemEntityImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.billId, billId) || other.billId == billId) &&
            (identical(other.quantity, quantity) ||
                other.quantity == quantity) &&
            (identical(other.description, description) ||
                other.description == description) &&
            (identical(other.unitPrice, unitPrice) ||
                other.unitPrice == unitPrice));
  }

  @override
  int get hashCode =>
      Object.hash(runtimeType, id, billId, quantity, description, unitPrice);

  /// Create a copy of BillItemEntity
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$BillItemEntityImplCopyWith<_$BillItemEntityImpl> get copyWith =>
      __$$BillItemEntityImplCopyWithImpl<_$BillItemEntityImpl>(
          this, _$identity);
}

abstract class _BillItemEntity implements BillItemEntity {
  const factory _BillItemEntity(
      {required final String id,
      required final String billId,
      required final double quantity,
      required final String description,
      required final double unitPrice}) = _$BillItemEntityImpl;

  @override
  String get id;
  @override
  String get billId;
  @override
  double get quantity;
  @override
  String get description;
  @override
  double get unitPrice;

  /// Create a copy of BillItemEntity
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$BillItemEntityImplCopyWith<_$BillItemEntityImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
