// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'salary_run_entity.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

/// @nodoc
mixin _$SalaryRunEntity {
  String get id => throw _privateConstructorUsedError;
  double get netSalary => throw _privateConstructorUsedError;
  DateTime get createdAt => throw _privateConstructorUsedError;
  String get staffId => throw _privateConstructorUsedError;
  int get month => throw _privateConstructorUsedError; // 1 - 12
  int get year => throw _privateConstructorUsedError;

  /// Create a copy of SalaryRunEntity
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $SalaryRunEntityCopyWith<SalaryRunEntity> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $SalaryRunEntityCopyWith<$Res> {
  factory $SalaryRunEntityCopyWith(
          SalaryRunEntity value, $Res Function(SalaryRunEntity) then) =
      _$SalaryRunEntityCopyWithImpl<$Res, SalaryRunEntity>;
  @useResult
  $Res call(
      {String id,
      double netSalary,
      DateTime createdAt,
      String staffId,
      int month,
      int year});
}

/// @nodoc
class _$SalaryRunEntityCopyWithImpl<$Res, $Val extends SalaryRunEntity>
    implements $SalaryRunEntityCopyWith<$Res> {
  _$SalaryRunEntityCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of SalaryRunEntity
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? netSalary = null,
    Object? createdAt = null,
    Object? staffId = null,
    Object? month = null,
    Object? year = null,
  }) {
    return _then(_value.copyWith(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      netSalary: null == netSalary
          ? _value.netSalary
          : netSalary // ignore: cast_nullable_to_non_nullable
              as double,
      createdAt: null == createdAt
          ? _value.createdAt
          : createdAt // ignore: cast_nullable_to_non_nullable
              as DateTime,
      staffId: null == staffId
          ? _value.staffId
          : staffId // ignore: cast_nullable_to_non_nullable
              as String,
      month: null == month
          ? _value.month
          : month // ignore: cast_nullable_to_non_nullable
              as int,
      year: null == year
          ? _value.year
          : year // ignore: cast_nullable_to_non_nullable
              as int,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$SalaryRunEntityImplCopyWith<$Res>
    implements $SalaryRunEntityCopyWith<$Res> {
  factory _$$SalaryRunEntityImplCopyWith(_$SalaryRunEntityImpl value,
          $Res Function(_$SalaryRunEntityImpl) then) =
      __$$SalaryRunEntityImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {String id,
      double netSalary,
      DateTime createdAt,
      String staffId,
      int month,
      int year});
}

/// @nodoc
class __$$SalaryRunEntityImplCopyWithImpl<$Res>
    extends _$SalaryRunEntityCopyWithImpl<$Res, _$SalaryRunEntityImpl>
    implements _$$SalaryRunEntityImplCopyWith<$Res> {
  __$$SalaryRunEntityImplCopyWithImpl(
      _$SalaryRunEntityImpl _value, $Res Function(_$SalaryRunEntityImpl) _then)
      : super(_value, _then);

  /// Create a copy of SalaryRunEntity
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? netSalary = null,
    Object? createdAt = null,
    Object? staffId = null,
    Object? month = null,
    Object? year = null,
  }) {
    return _then(_$SalaryRunEntityImpl(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      netSalary: null == netSalary
          ? _value.netSalary
          : netSalary // ignore: cast_nullable_to_non_nullable
              as double,
      createdAt: null == createdAt
          ? _value.createdAt
          : createdAt // ignore: cast_nullable_to_non_nullable
              as DateTime,
      staffId: null == staffId
          ? _value.staffId
          : staffId // ignore: cast_nullable_to_non_nullable
              as String,
      month: null == month
          ? _value.month
          : month // ignore: cast_nullable_to_non_nullable
              as int,
      year: null == year
          ? _value.year
          : year // ignore: cast_nullable_to_non_nullable
              as int,
    ));
  }
}

/// @nodoc

class _$SalaryRunEntityImpl implements _SalaryRunEntity {
  const _$SalaryRunEntityImpl(
      {required this.id,
      required this.netSalary,
      required this.createdAt,
      required this.staffId,
      required this.month,
      required this.year});

  @override
  final String id;
  @override
  final double netSalary;
  @override
  final DateTime createdAt;
  @override
  final String staffId;
  @override
  final int month;
// 1 - 12
  @override
  final int year;

  @override
  String toString() {
    return 'SalaryRunEntity(id: $id, netSalary: $netSalary, createdAt: $createdAt, staffId: $staffId, month: $month, year: $year)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$SalaryRunEntityImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.netSalary, netSalary) ||
                other.netSalary == netSalary) &&
            (identical(other.createdAt, createdAt) ||
                other.createdAt == createdAt) &&
            (identical(other.staffId, staffId) || other.staffId == staffId) &&
            (identical(other.month, month) || other.month == month) &&
            (identical(other.year, year) || other.year == year));
  }

  @override
  int get hashCode =>
      Object.hash(runtimeType, id, netSalary, createdAt, staffId, month, year);

  /// Create a copy of SalaryRunEntity
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$SalaryRunEntityImplCopyWith<_$SalaryRunEntityImpl> get copyWith =>
      __$$SalaryRunEntityImplCopyWithImpl<_$SalaryRunEntityImpl>(
          this, _$identity);
}

abstract class _SalaryRunEntity implements SalaryRunEntity {
  const factory _SalaryRunEntity(
      {required final String id,
      required final double netSalary,
      required final DateTime createdAt,
      required final String staffId,
      required final int month,
      required final int year}) = _$SalaryRunEntityImpl;

  @override
  String get id;
  @override
  double get netSalary;
  @override
  DateTime get createdAt;
  @override
  String get staffId;
  @override
  int get month; // 1 - 12
  @override
  int get year;

  /// Create a copy of SalaryRunEntity
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$SalaryRunEntityImplCopyWith<_$SalaryRunEntityImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
