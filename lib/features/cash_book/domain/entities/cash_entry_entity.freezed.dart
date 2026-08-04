// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'cash_entry_entity.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

/// @nodoc
mixin _$CashEntryEntity {
  String get id => throw _privateConstructorUsedError;
  String get businessId => throw _privateConstructorUsedError;
  String get type => throw _privateConstructorUsedError; // 'income' | 'expense'
  double get amount => throw _privateConstructorUsedError;
  String get category => throw _privateConstructorUsedError;
  String? get description => throw _privateConstructorUsedError;
  String? get imagePath => throw _privateConstructorUsedError;
  DateTime get entryDate => throw _privateConstructorUsedError;
  DateTime get createdAt => throw _privateConstructorUsedError;
  bool get isDeleted => throw _privateConstructorUsedError;

  /// Create a copy of CashEntryEntity
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $CashEntryEntityCopyWith<CashEntryEntity> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $CashEntryEntityCopyWith<$Res> {
  factory $CashEntryEntityCopyWith(
          CashEntryEntity value, $Res Function(CashEntryEntity) then) =
      _$CashEntryEntityCopyWithImpl<$Res, CashEntryEntity>;
  @useResult
  $Res call(
      {String id,
      String businessId,
      String type,
      double amount,
      String category,
      String? description,
      String? imagePath,
      DateTime entryDate,
      DateTime createdAt,
      bool isDeleted});
}

/// @nodoc
class _$CashEntryEntityCopyWithImpl<$Res, $Val extends CashEntryEntity>
    implements $CashEntryEntityCopyWith<$Res> {
  _$CashEntryEntityCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of CashEntryEntity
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
abstract class _$$CashEntryEntityImplCopyWith<$Res>
    implements $CashEntryEntityCopyWith<$Res> {
  factory _$$CashEntryEntityImplCopyWith(_$CashEntryEntityImpl value,
          $Res Function(_$CashEntryEntityImpl) then) =
      __$$CashEntryEntityImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {String id,
      String businessId,
      String type,
      double amount,
      String category,
      String? description,
      String? imagePath,
      DateTime entryDate,
      DateTime createdAt,
      bool isDeleted});
}

/// @nodoc
class __$$CashEntryEntityImplCopyWithImpl<$Res>
    extends _$CashEntryEntityCopyWithImpl<$Res, _$CashEntryEntityImpl>
    implements _$$CashEntryEntityImplCopyWith<$Res> {
  __$$CashEntryEntityImplCopyWithImpl(
      _$CashEntryEntityImpl _value, $Res Function(_$CashEntryEntityImpl) _then)
      : super(_value, _then);

  /// Create a copy of CashEntryEntity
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
    return _then(_$CashEntryEntityImpl(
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

class _$CashEntryEntityImpl implements _CashEntryEntity {
  const _$CashEntryEntityImpl(
      {required this.id,
      required this.businessId,
      required this.type,
      required this.amount,
      required this.category,
      this.description,
      this.imagePath,
      required this.entryDate,
      required this.createdAt,
      required this.isDeleted});

  @override
  final String id;
  @override
  final String businessId;
  @override
  final String type;
// 'income' | 'expense'
  @override
  final double amount;
  @override
  final String category;
  @override
  final String? description;
  @override
  final String? imagePath;
  @override
  final DateTime entryDate;
  @override
  final DateTime createdAt;
  @override
  final bool isDeleted;

  @override
  String toString() {
    return 'CashEntryEntity(id: $id, businessId: $businessId, type: $type, amount: $amount, category: $category, description: $description, imagePath: $imagePath, entryDate: $entryDate, createdAt: $createdAt, isDeleted: $isDeleted)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$CashEntryEntityImpl &&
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

  @override
  int get hashCode => Object.hash(runtimeType, id, businessId, type, amount,
      category, description, imagePath, entryDate, createdAt, isDeleted);

  /// Create a copy of CashEntryEntity
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$CashEntryEntityImplCopyWith<_$CashEntryEntityImpl> get copyWith =>
      __$$CashEntryEntityImplCopyWithImpl<_$CashEntryEntityImpl>(
          this, _$identity);
}

abstract class _CashEntryEntity implements CashEntryEntity {
  const factory _CashEntryEntity(
      {required final String id,
      required final String businessId,
      required final String type,
      required final double amount,
      required final String category,
      final String? description,
      final String? imagePath,
      required final DateTime entryDate,
      required final DateTime createdAt,
      required final bool isDeleted}) = _$CashEntryEntityImpl;

  @override
  String get id;
  @override
  String get businessId;
  @override
  String get type; // 'income' | 'expense'
  @override
  double get amount;
  @override
  String get category;
  @override
  String? get description;
  @override
  String? get imagePath;
  @override
  DateTime get entryDate;
  @override
  DateTime get createdAt;
  @override
  bool get isDeleted;

  /// Create a copy of CashEntryEntity
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$CashEntryEntityImplCopyWith<_$CashEntryEntityImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
