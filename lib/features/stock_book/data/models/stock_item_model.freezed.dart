// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'stock_item_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

StockItemModel _$StockItemModelFromJson(Map<String, dynamic> json) {
  return _StockItemModel.fromJson(json);
}

/// @nodoc
mixin _$StockItemModel {
  String get id => throw _privateConstructorUsedError;
  @JsonKey(name: 'business_id')
  String get businessId => throw _privateConstructorUsedError;
  String get name => throw _privateConstructorUsedError;
  String get unit => throw _privateConstructorUsedError;
  @JsonKey(name: 'opening_stock')
  double get openingStock => throw _privateConstructorUsedError;
  @JsonKey(name: 'current_stock')
  double get currentStock => throw _privateConstructorUsedError;
  @JsonKey(name: 'low_stock_threshold')
  double get lowStockThreshold => throw _privateConstructorUsedError;
  @JsonKey(name: 'cost_price')
  double? get costPrice => throw _privateConstructorUsedError;
  @JsonKey(name: 'selling_price')
  double? get sellingPrice => throw _privateConstructorUsedError;
  @JsonKey(name: 'is_archived')
  bool get isArchived => throw _privateConstructorUsedError;
  @JsonKey(name: 'created_at')
  DateTime get createdAt => throw _privateConstructorUsedError;

  /// Serializes this StockItemModel to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of StockItemModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $StockItemModelCopyWith<StockItemModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $StockItemModelCopyWith<$Res> {
  factory $StockItemModelCopyWith(
          StockItemModel value, $Res Function(StockItemModel) then) =
      _$StockItemModelCopyWithImpl<$Res, StockItemModel>;
  @useResult
  $Res call(
      {String id,
      @JsonKey(name: 'business_id') String businessId,
      String name,
      String unit,
      @JsonKey(name: 'opening_stock') double openingStock,
      @JsonKey(name: 'current_stock') double currentStock,
      @JsonKey(name: 'low_stock_threshold') double lowStockThreshold,
      @JsonKey(name: 'cost_price') double? costPrice,
      @JsonKey(name: 'selling_price') double? sellingPrice,
      @JsonKey(name: 'is_archived') bool isArchived,
      @JsonKey(name: 'created_at') DateTime createdAt});
}

/// @nodoc
class _$StockItemModelCopyWithImpl<$Res, $Val extends StockItemModel>
    implements $StockItemModelCopyWith<$Res> {
  _$StockItemModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of StockItemModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? businessId = null,
    Object? name = null,
    Object? unit = null,
    Object? openingStock = null,
    Object? currentStock = null,
    Object? lowStockThreshold = null,
    Object? costPrice = freezed,
    Object? sellingPrice = freezed,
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
      name: null == name
          ? _value.name
          : name // ignore: cast_nullable_to_non_nullable
              as String,
      unit: null == unit
          ? _value.unit
          : unit // ignore: cast_nullable_to_non_nullable
              as String,
      openingStock: null == openingStock
          ? _value.openingStock
          : openingStock // ignore: cast_nullable_to_non_nullable
              as double,
      currentStock: null == currentStock
          ? _value.currentStock
          : currentStock // ignore: cast_nullable_to_non_nullable
              as double,
      lowStockThreshold: null == lowStockThreshold
          ? _value.lowStockThreshold
          : lowStockThreshold // ignore: cast_nullable_to_non_nullable
              as double,
      costPrice: freezed == costPrice
          ? _value.costPrice
          : costPrice // ignore: cast_nullable_to_non_nullable
              as double?,
      sellingPrice: freezed == sellingPrice
          ? _value.sellingPrice
          : sellingPrice // ignore: cast_nullable_to_non_nullable
              as double?,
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
abstract class _$$StockItemModelImplCopyWith<$Res>
    implements $StockItemModelCopyWith<$Res> {
  factory _$$StockItemModelImplCopyWith(_$StockItemModelImpl value,
          $Res Function(_$StockItemModelImpl) then) =
      __$$StockItemModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {String id,
      @JsonKey(name: 'business_id') String businessId,
      String name,
      String unit,
      @JsonKey(name: 'opening_stock') double openingStock,
      @JsonKey(name: 'current_stock') double currentStock,
      @JsonKey(name: 'low_stock_threshold') double lowStockThreshold,
      @JsonKey(name: 'cost_price') double? costPrice,
      @JsonKey(name: 'selling_price') double? sellingPrice,
      @JsonKey(name: 'is_archived') bool isArchived,
      @JsonKey(name: 'created_at') DateTime createdAt});
}

/// @nodoc
class __$$StockItemModelImplCopyWithImpl<$Res>
    extends _$StockItemModelCopyWithImpl<$Res, _$StockItemModelImpl>
    implements _$$StockItemModelImplCopyWith<$Res> {
  __$$StockItemModelImplCopyWithImpl(
      _$StockItemModelImpl _value, $Res Function(_$StockItemModelImpl) _then)
      : super(_value, _then);

  /// Create a copy of StockItemModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? businessId = null,
    Object? name = null,
    Object? unit = null,
    Object? openingStock = null,
    Object? currentStock = null,
    Object? lowStockThreshold = null,
    Object? costPrice = freezed,
    Object? sellingPrice = freezed,
    Object? isArchived = null,
    Object? createdAt = null,
  }) {
    return _then(_$StockItemModelImpl(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      businessId: null == businessId
          ? _value.businessId
          : businessId // ignore: cast_nullable_to_non_nullable
              as String,
      name: null == name
          ? _value.name
          : name // ignore: cast_nullable_to_non_nullable
              as String,
      unit: null == unit
          ? _value.unit
          : unit // ignore: cast_nullable_to_non_nullable
              as String,
      openingStock: null == openingStock
          ? _value.openingStock
          : openingStock // ignore: cast_nullable_to_non_nullable
              as double,
      currentStock: null == currentStock
          ? _value.currentStock
          : currentStock // ignore: cast_nullable_to_non_nullable
              as double,
      lowStockThreshold: null == lowStockThreshold
          ? _value.lowStockThreshold
          : lowStockThreshold // ignore: cast_nullable_to_non_nullable
              as double,
      costPrice: freezed == costPrice
          ? _value.costPrice
          : costPrice // ignore: cast_nullable_to_non_nullable
              as double?,
      sellingPrice: freezed == sellingPrice
          ? _value.sellingPrice
          : sellingPrice // ignore: cast_nullable_to_non_nullable
              as double?,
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
@JsonSerializable()
class _$StockItemModelImpl extends _StockItemModel {
  const _$StockItemModelImpl(
      {required this.id,
      @JsonKey(name: 'business_id') required this.businessId,
      required this.name,
      required this.unit,
      @JsonKey(name: 'opening_stock') required this.openingStock,
      @JsonKey(name: 'current_stock') required this.currentStock,
      @JsonKey(name: 'low_stock_threshold') required this.lowStockThreshold,
      @JsonKey(name: 'cost_price') this.costPrice,
      @JsonKey(name: 'selling_price') this.sellingPrice,
      @JsonKey(name: 'is_archived') required this.isArchived,
      @JsonKey(name: 'created_at') required this.createdAt})
      : super._();

  factory _$StockItemModelImpl.fromJson(Map<String, dynamic> json) =>
      _$$StockItemModelImplFromJson(json);

  @override
  final String id;
  @override
  @JsonKey(name: 'business_id')
  final String businessId;
  @override
  final String name;
  @override
  final String unit;
  @override
  @JsonKey(name: 'opening_stock')
  final double openingStock;
  @override
  @JsonKey(name: 'current_stock')
  final double currentStock;
  @override
  @JsonKey(name: 'low_stock_threshold')
  final double lowStockThreshold;
  @override
  @JsonKey(name: 'cost_price')
  final double? costPrice;
  @override
  @JsonKey(name: 'selling_price')
  final double? sellingPrice;
  @override
  @JsonKey(name: 'is_archived')
  final bool isArchived;
  @override
  @JsonKey(name: 'created_at')
  final DateTime createdAt;

  @override
  String toString() {
    return 'StockItemModel(id: $id, businessId: $businessId, name: $name, unit: $unit, openingStock: $openingStock, currentStock: $currentStock, lowStockThreshold: $lowStockThreshold, costPrice: $costPrice, sellingPrice: $sellingPrice, isArchived: $isArchived, createdAt: $createdAt)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$StockItemModelImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.businessId, businessId) ||
                other.businessId == businessId) &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.unit, unit) || other.unit == unit) &&
            (identical(other.openingStock, openingStock) ||
                other.openingStock == openingStock) &&
            (identical(other.currentStock, currentStock) ||
                other.currentStock == currentStock) &&
            (identical(other.lowStockThreshold, lowStockThreshold) ||
                other.lowStockThreshold == lowStockThreshold) &&
            (identical(other.costPrice, costPrice) ||
                other.costPrice == costPrice) &&
            (identical(other.sellingPrice, sellingPrice) ||
                other.sellingPrice == sellingPrice) &&
            (identical(other.isArchived, isArchived) ||
                other.isArchived == isArchived) &&
            (identical(other.createdAt, createdAt) ||
                other.createdAt == createdAt));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
      runtimeType,
      id,
      businessId,
      name,
      unit,
      openingStock,
      currentStock,
      lowStockThreshold,
      costPrice,
      sellingPrice,
      isArchived,
      createdAt);

  /// Create a copy of StockItemModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$StockItemModelImplCopyWith<_$StockItemModelImpl> get copyWith =>
      __$$StockItemModelImplCopyWithImpl<_$StockItemModelImpl>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$StockItemModelImplToJson(
      this,
    );
  }
}

abstract class _StockItemModel extends StockItemModel {
  const factory _StockItemModel(
          {required final String id,
          @JsonKey(name: 'business_id') required final String businessId,
          required final String name,
          required final String unit,
          @JsonKey(name: 'opening_stock') required final double openingStock,
          @JsonKey(name: 'current_stock') required final double currentStock,
          @JsonKey(name: 'low_stock_threshold')
          required final double lowStockThreshold,
          @JsonKey(name: 'cost_price') final double? costPrice,
          @JsonKey(name: 'selling_price') final double? sellingPrice,
          @JsonKey(name: 'is_archived') required final bool isArchived,
          @JsonKey(name: 'created_at') required final DateTime createdAt}) =
      _$StockItemModelImpl;
  const _StockItemModel._() : super._();

  factory _StockItemModel.fromJson(Map<String, dynamic> json) =
      _$StockItemModelImpl.fromJson;

  @override
  String get id;
  @override
  @JsonKey(name: 'business_id')
  String get businessId;
  @override
  String get name;
  @override
  String get unit;
  @override
  @JsonKey(name: 'opening_stock')
  double get openingStock;
  @override
  @JsonKey(name: 'current_stock')
  double get currentStock;
  @override
  @JsonKey(name: 'low_stock_threshold')
  double get lowStockThreshold;
  @override
  @JsonKey(name: 'cost_price')
  double? get costPrice;
  @override
  @JsonKey(name: 'selling_price')
  double? get sellingPrice;
  @override
  @JsonKey(name: 'is_archived')
  bool get isArchived;
  @override
  @JsonKey(name: 'created_at')
  DateTime get createdAt;

  /// Create a copy of StockItemModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$StockItemModelImplCopyWith<_$StockItemModelImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
