// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'bill_item_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

BillItemModel _$BillItemModelFromJson(Map<String, dynamic> json) {
  return _BillItemModel.fromJson(json);
}

/// @nodoc
mixin _$BillItemModel {
  String get id => throw _privateConstructorUsedError;
  @JsonKey(name: 'bill_id')
  String get billId => throw _privateConstructorUsedError;
  double get quantity => throw _privateConstructorUsedError;
  String get description => throw _privateConstructorUsedError;
  @JsonKey(name: 'unit_price')
  double get unitPrice => throw _privateConstructorUsedError;

  /// Serializes this BillItemModel to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of BillItemModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $BillItemModelCopyWith<BillItemModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $BillItemModelCopyWith<$Res> {
  factory $BillItemModelCopyWith(
          BillItemModel value, $Res Function(BillItemModel) then) =
      _$BillItemModelCopyWithImpl<$Res, BillItemModel>;
  @useResult
  $Res call(
      {String id,
      @JsonKey(name: 'bill_id') String billId,
      double quantity,
      String description,
      @JsonKey(name: 'unit_price') double unitPrice});
}

/// @nodoc
class _$BillItemModelCopyWithImpl<$Res, $Val extends BillItemModel>
    implements $BillItemModelCopyWith<$Res> {
  _$BillItemModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of BillItemModel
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
abstract class _$$BillItemModelImplCopyWith<$Res>
    implements $BillItemModelCopyWith<$Res> {
  factory _$$BillItemModelImplCopyWith(
          _$BillItemModelImpl value, $Res Function(_$BillItemModelImpl) then) =
      __$$BillItemModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {String id,
      @JsonKey(name: 'bill_id') String billId,
      double quantity,
      String description,
      @JsonKey(name: 'unit_price') double unitPrice});
}

/// @nodoc
class __$$BillItemModelImplCopyWithImpl<$Res>
    extends _$BillItemModelCopyWithImpl<$Res, _$BillItemModelImpl>
    implements _$$BillItemModelImplCopyWith<$Res> {
  __$$BillItemModelImplCopyWithImpl(
      _$BillItemModelImpl _value, $Res Function(_$BillItemModelImpl) _then)
      : super(_value, _then);

  /// Create a copy of BillItemModel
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
    return _then(_$BillItemModelImpl(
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
@JsonSerializable()
class _$BillItemModelImpl extends _BillItemModel {
  const _$BillItemModelImpl(
      {required this.id,
      @JsonKey(name: 'bill_id') required this.billId,
      required this.quantity,
      required this.description,
      @JsonKey(name: 'unit_price') required this.unitPrice})
      : super._();

  factory _$BillItemModelImpl.fromJson(Map<String, dynamic> json) =>
      _$$BillItemModelImplFromJson(json);

  @override
  final String id;
  @override
  @JsonKey(name: 'bill_id')
  final String billId;
  @override
  final double quantity;
  @override
  final String description;
  @override
  @JsonKey(name: 'unit_price')
  final double unitPrice;

  @override
  String toString() {
    return 'BillItemModel(id: $id, billId: $billId, quantity: $quantity, description: $description, unitPrice: $unitPrice)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$BillItemModelImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.billId, billId) || other.billId == billId) &&
            (identical(other.quantity, quantity) ||
                other.quantity == quantity) &&
            (identical(other.description, description) ||
                other.description == description) &&
            (identical(other.unitPrice, unitPrice) ||
                other.unitPrice == unitPrice));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode =>
      Object.hash(runtimeType, id, billId, quantity, description, unitPrice);

  /// Create a copy of BillItemModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$BillItemModelImplCopyWith<_$BillItemModelImpl> get copyWith =>
      __$$BillItemModelImplCopyWithImpl<_$BillItemModelImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$BillItemModelImplToJson(
      this,
    );
  }
}

abstract class _BillItemModel extends BillItemModel {
  const factory _BillItemModel(
          {required final String id,
          @JsonKey(name: 'bill_id') required final String billId,
          required final double quantity,
          required final String description,
          @JsonKey(name: 'unit_price') required final double unitPrice}) =
      _$BillItemModelImpl;
  const _BillItemModel._() : super._();

  factory _BillItemModel.fromJson(Map<String, dynamic> json) =
      _$BillItemModelImpl.fromJson;

  @override
  String get id;
  @override
  @JsonKey(name: 'bill_id')
  String get billId;
  @override
  double get quantity;
  @override
  String get description;
  @override
  @JsonKey(name: 'unit_price')
  double get unitPrice;

  /// Create a copy of BillItemModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$BillItemModelImplCopyWith<_$BillItemModelImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
