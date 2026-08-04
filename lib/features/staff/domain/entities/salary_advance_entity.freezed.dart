// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'salary_advance_entity.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

/// @nodoc
mixin _$SalaryAdvanceEntity {
  String get id => throw _privateConstructorUsedError;
  double get amount => throw _privateConstructorUsedError;
  DateTime get createdAt => throw _privateConstructorUsedError;
  String get staffId => throw _privateConstructorUsedError;
  DateTime get advanceDate => throw _privateConstructorUsedError;

  /// Create a copy of SalaryAdvanceEntity
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $SalaryAdvanceEntityCopyWith<SalaryAdvanceEntity> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $SalaryAdvanceEntityCopyWith<$Res> {
  factory $SalaryAdvanceEntityCopyWith(
          SalaryAdvanceEntity value, $Res Function(SalaryAdvanceEntity) then) =
      _$SalaryAdvanceEntityCopyWithImpl<$Res, SalaryAdvanceEntity>;
  @useResult
  $Res call(
      {String id,
      double amount,
      DateTime createdAt,
      String staffId,
      DateTime advanceDate});
}

/// @nodoc
class _$SalaryAdvanceEntityCopyWithImpl<$Res, $Val extends SalaryAdvanceEntity>
    implements $SalaryAdvanceEntityCopyWith<$Res> {
  _$SalaryAdvanceEntityCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of SalaryAdvanceEntity
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? amount = null,
    Object? createdAt = null,
    Object? staffId = null,
    Object? advanceDate = null,
  }) {
    return _then(_value.copyWith(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      amount: null == amount
          ? _value.amount
          : amount // ignore: cast_nullable_to_non_nullable
              as double,
      createdAt: null == createdAt
          ? _value.createdAt
          : createdAt // ignore: cast_nullable_to_non_nullable
              as DateTime,
      staffId: null == staffId
          ? _value.staffId
          : staffId // ignore: cast_nullable_to_non_nullable
              as String,
      advanceDate: null == advanceDate
          ? _value.advanceDate
          : advanceDate // ignore: cast_nullable_to_non_nullable
              as DateTime,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$SalaryAdvanceEntityImplCopyWith<$Res>
    implements $SalaryAdvanceEntityCopyWith<$Res> {
  factory _$$SalaryAdvanceEntityImplCopyWith(_$SalaryAdvanceEntityImpl value,
          $Res Function(_$SalaryAdvanceEntityImpl) then) =
      __$$SalaryAdvanceEntityImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {String id,
      double amount,
      DateTime createdAt,
      String staffId,
      DateTime advanceDate});
}

/// @nodoc
class __$$SalaryAdvanceEntityImplCopyWithImpl<$Res>
    extends _$SalaryAdvanceEntityCopyWithImpl<$Res, _$SalaryAdvanceEntityImpl>
    implements _$$SalaryAdvanceEntityImplCopyWith<$Res> {
  __$$SalaryAdvanceEntityImplCopyWithImpl(_$SalaryAdvanceEntityImpl _value,
      $Res Function(_$SalaryAdvanceEntityImpl) _then)
      : super(_value, _then);

  /// Create a copy of SalaryAdvanceEntity
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? amount = null,
    Object? createdAt = null,
    Object? staffId = null,
    Object? advanceDate = null,
  }) {
    return _then(_$SalaryAdvanceEntityImpl(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      amount: null == amount
          ? _value.amount
          : amount // ignore: cast_nullable_to_non_nullable
              as double,
      createdAt: null == createdAt
          ? _value.createdAt
          : createdAt // ignore: cast_nullable_to_non_nullable
              as DateTime,
      staffId: null == staffId
          ? _value.staffId
          : staffId // ignore: cast_nullable_to_non_nullable
              as String,
      advanceDate: null == advanceDate
          ? _value.advanceDate
          : advanceDate // ignore: cast_nullable_to_non_nullable
              as DateTime,
    ));
  }
}

/// @nodoc

class _$SalaryAdvanceEntityImpl implements _SalaryAdvanceEntity {
  const _$SalaryAdvanceEntityImpl(
      {required this.id,
      required this.amount,
      required this.createdAt,
      required this.staffId,
      required this.advanceDate});

  @override
  final String id;
  @override
  final double amount;
  @override
  final DateTime createdAt;
  @override
  final String staffId;
  @override
  final DateTime advanceDate;

  @override
  String toString() {
    return 'SalaryAdvanceEntity(id: $id, amount: $amount, createdAt: $createdAt, staffId: $staffId, advanceDate: $advanceDate)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$SalaryAdvanceEntityImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.amount, amount) || other.amount == amount) &&
            (identical(other.createdAt, createdAt) ||
                other.createdAt == createdAt) &&
            (identical(other.staffId, staffId) || other.staffId == staffId) &&
            (identical(other.advanceDate, advanceDate) ||
                other.advanceDate == advanceDate));
  }

  @override
  int get hashCode =>
      Object.hash(runtimeType, id, amount, createdAt, staffId, advanceDate);

  /// Create a copy of SalaryAdvanceEntity
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$SalaryAdvanceEntityImplCopyWith<_$SalaryAdvanceEntityImpl> get copyWith =>
      __$$SalaryAdvanceEntityImplCopyWithImpl<_$SalaryAdvanceEntityImpl>(
          this, _$identity);
}

abstract class _SalaryAdvanceEntity implements SalaryAdvanceEntity {
  const factory _SalaryAdvanceEntity(
      {required final String id,
      required final double amount,
      required final DateTime createdAt,
      required final String staffId,
      required final DateTime advanceDate}) = _$SalaryAdvanceEntityImpl;

  @override
  String get id;
  @override
  double get amount;
  @override
  DateTime get createdAt;
  @override
  String get staffId;
  @override
  DateTime get advanceDate;

  /// Create a copy of SalaryAdvanceEntity
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$SalaryAdvanceEntityImplCopyWith<_$SalaryAdvanceEntityImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
