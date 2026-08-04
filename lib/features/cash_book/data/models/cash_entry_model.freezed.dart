// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'cash_entry_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

CashEntryModel _$CashEntryModelFromJson(Map<String, dynamic> json) {
  return _CashEntryModel.fromJson(json);
}

/// @nodoc
mixin _$CashEntryModel {
  String get id => throw _privateConstructorUsedError;
  @JsonKey(name: 'business_id')
  String get businessId => throw _privateConstructorUsedError;
  String get type => throw _privateConstructorUsedError;
  double get amount => throw _privateConstructorUsedError;
  String get category => throw _privateConstructorUsedError;
  String? get description => throw _privateConstructorUsedError;
  @JsonKey(name: 'image_path')
  String? get imagePath => throw _privateConstructorUsedError;
  @JsonKey(name: 'entry_date')
  DateTime get entryDate => throw _privateConstructorUsedError;
  @JsonKey(name: 'created_at')
  DateTime get createdAt => throw _privateConstructorUsedError;
  @JsonKey(name: 'is_deleted')
  bool get isDeleted => throw _privateConstructorUsedError;

  /// Serializes this CashEntryModel to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of CashEntryModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $CashEntryModelCopyWith<CashEntryModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $CashEntryModelCopyWith<$Res> {
  factory $CashEntryModelCopyWith(
          CashEntryModel value, $Res Function(CashEntryModel) then) =
      _$CashEntryModelCopyWithImpl<$Res, CashEntryModel>;
  @useResult
  $Res call(
      {String id,
      @JsonKey(name: 'business_id') String businessId,
      String type,
      double amount,
      String category,
      String? description,
      @JsonKey(name: 'image_path') String? imagePath,
      @JsonKey(name: 'entry_date') DateTime entryDate,
      @JsonKey(name: 'created_at') DateTime createdAt,
      @JsonKey(name: 'is_deleted') bool isDeleted});
}

/// @nodoc
class _$CashEntryModelCopyWithImpl<$Res, $Val extends CashEntryModel>
    implements $CashEntryModelCopyWith<$Res> {
  _$CashEntryModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of CashEntryModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? businessId = null,
    Object? type = null,
    Object? amount = null,
    Object? category = null,
    Object? description = freezed,
    Object? imagePath = freezed,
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
      type: null == type
          ? _value.type
          : type // ignore: cast_nullable_to_non_nullable
              as String,
      amount: null == amount
          ? _value.amount
          : amount // ignore: cast_nullable_to_non_nullable
              as double,
      category: null == category
          ? _value.category
          : category // ignore: cast_nullable_to_non_nullable
              as String,
      description: freezed == description
          ? _value.description
          : description // ignore: cast_nullable_to_non_nullable
              as String?,
      imagePath: freezed == imagePath
          ? _value.imagePath
          : imagePath // ignore: cast_nullable_to_non_nullable
              as String?,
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
abstract class _$$CashEntryModelImplCopyWith<$Res>
    implements $CashEntryModelCopyWith<$Res> {
  factory _$$CashEntryModelImplCopyWith(_$CashEntryModelImpl value,
          $Res Function(_$CashEntryModelImpl) then) =
      __$$CashEntryModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {String id,
      @JsonKey(name: 'business_id') String businessId,
      String type,
      double amount,
      String category,
      String? description,
      @JsonKey(name: 'image_path') String? imagePath,
      @JsonKey(name: 'entry_date') DateTime entryDate,
      @JsonKey(name: 'created_at') DateTime createdAt,
      @JsonKey(name: 'is_deleted') bool isDeleted});
}

/// @nodoc
class __$$CashEntryModelImplCopyWithImpl<$Res>
    extends _$CashEntryModelCopyWithImpl<$Res, _$CashEntryModelImpl>
    implements _$$CashEntryModelImplCopyWith<$Res> {
  __$$CashEntryModelImplCopyWithImpl(
      _$CashEntryModelImpl _value, $Res Function(_$CashEntryModelImpl) _then)
      : super(_value, _then);

  /// Create a copy of CashEntryModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? businessId = null,
    Object? type = null,
    Object? amount = null,
    Object? category = null,
    Object? description = freezed,
    Object? imagePath = freezed,
    Object? entryDate = null,
    Object? createdAt = null,
    Object? isDeleted = null,
  }) {
    return _then(_$CashEntryModelImpl(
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
      amount: null == amount
          ? _value.amount
          : amount // ignore: cast_nullable_to_non_nullable
              as double,
      category: null == category
          ? _value.category
          : category // ignore: cast_nullable_to_non_nullable
              as String,
      description: freezed == description
          ? _value.description
          : description // ignore: cast_nullable_to_non_nullable
              as String?,
      imagePath: freezed == imagePath
          ? _value.imagePath
          : imagePath // ignore: cast_nullable_to_non_nullable
              as String?,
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
@JsonSerializable()
class _$CashEntryModelImpl extends _CashEntryModel {
  const _$CashEntryModelImpl(
      {required this.id,
      @JsonKey(name: 'business_id') required this.businessId,
      required this.type,
      required this.amount,
      required this.category,
      this.description,
      @JsonKey(name: 'image_path') this.imagePath,
      @JsonKey(name: 'entry_date') required this.entryDate,
      @JsonKey(name: 'created_at') required this.createdAt,
      @JsonKey(name: 'is_deleted') required this.isDeleted})
      : super._();

  factory _$CashEntryModelImpl.fromJson(Map<String, dynamic> json) =>
      _$$CashEntryModelImplFromJson(json);

  @override
  final String id;
  @override
  @JsonKey(name: 'business_id')
  final String businessId;
  @override
  final String type;
  @override
  final double amount;
  @override
  final String category;
  @override
  final String? description;
  @override
  @JsonKey(name: 'image_path')
  final String? imagePath;
  @override
  @JsonKey(name: 'entry_date')
  final DateTime entryDate;
  @override
  @JsonKey(name: 'created_at')
  final DateTime createdAt;
  @override
  @JsonKey(name: 'is_deleted')
  final bool isDeleted;

  @override
  String toString() {
    return 'CashEntryModel(id: $id, businessId: $businessId, type: $type, amount: $amount, category: $category, description: $description, imagePath: $imagePath, entryDate: $entryDate, createdAt: $createdAt, isDeleted: $isDeleted)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$CashEntryModelImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.businessId, businessId) ||
                other.businessId == businessId) &&
            (identical(other.type, type) || other.type == type) &&
            (identical(other.amount, amount) || other.amount == amount) &&
            (identical(other.category, category) ||
                other.category == category) &&
            (identical(other.description, description) ||
                other.description == description) &&
            (identical(other.imagePath, imagePath) ||
                other.imagePath == imagePath) &&
            (identical(other.entryDate, entryDate) ||
                other.entryDate == entryDate) &&
            (identical(other.createdAt, createdAt) ||
                other.createdAt == createdAt) &&
            (identical(other.isDeleted, isDeleted) ||
                other.isDeleted == isDeleted));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, id, businessId, type, amount,
      category, description, imagePath, entryDate, createdAt, isDeleted);

  /// Create a copy of CashEntryModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$CashEntryModelImplCopyWith<_$CashEntryModelImpl> get copyWith =>
      __$$CashEntryModelImplCopyWithImpl<_$CashEntryModelImpl>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$CashEntryModelImplToJson(
      this,
    );
  }
}

abstract class _CashEntryModel extends CashEntryModel {
  const factory _CashEntryModel(
          {required final String id,
          @JsonKey(name: 'business_id') required final String businessId,
          required final String type,
          required final double amount,
          required final String category,
          final String? description,
          @JsonKey(name: 'image_path') final String? imagePath,
          @JsonKey(name: 'entry_date') required final DateTime entryDate,
          @JsonKey(name: 'created_at') required final DateTime createdAt,
          @JsonKey(name: 'is_deleted') required final bool isDeleted}) =
      _$CashEntryModelImpl;
  const _CashEntryModel._() : super._();

  factory _CashEntryModel.fromJson(Map<String, dynamic> json) =
      _$CashEntryModelImpl.fromJson;

  @override
  String get id;
  @override
  @JsonKey(name: 'business_id')
  String get businessId;
  @override
  String get type;
  @override
  double get amount;
  @override
  String get category;
  @override
  String? get description;
  @override
  @JsonKey(name: 'image_path')
  String? get imagePath;
  @override
  @JsonKey(name: 'entry_date')
  DateTime get entryDate;
  @override
  @JsonKey(name: 'created_at')
  DateTime get createdAt;
  @override
  @JsonKey(name: 'is_deleted')
  bool get isDeleted;

  /// Create a copy of CashEntryModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$CashEntryModelImplCopyWith<_$CashEntryModelImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
