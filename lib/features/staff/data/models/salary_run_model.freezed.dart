// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'salary_run_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

SalaryRunModel _$SalaryRunModelFromJson(Map<String, dynamic> json) {
  return _SalaryRunModel.fromJson(json);
}

/// @nodoc
mixin _$SalaryRunModel {
  String get id => throw _privateConstructorUsedError;
  @JsonKey(name: 'net_salary')
  double get netSalary => throw _privateConstructorUsedError;
  @JsonKey(name: 'created_at')
  DateTime get createdAt => throw _privateConstructorUsedError;
  @JsonKey(name: 'staff_id')
  String get staffId => throw _privateConstructorUsedError;
  int get month => throw _privateConstructorUsedError;
  int get year => throw _privateConstructorUsedError;

  /// Serializes this SalaryRunModel to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of SalaryRunModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $SalaryRunModelCopyWith<SalaryRunModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $SalaryRunModelCopyWith<$Res> {
  factory $SalaryRunModelCopyWith(
          SalaryRunModel value, $Res Function(SalaryRunModel) then) =
      _$SalaryRunModelCopyWithImpl<$Res, SalaryRunModel>;
  @useResult
  $Res call(
      {String id,
      @JsonKey(name: 'net_salary') double netSalary,
      @JsonKey(name: 'created_at') DateTime createdAt,
      @JsonKey(name: 'staff_id') String staffId,
      int month,
      int year});
}

/// @nodoc
class _$SalaryRunModelCopyWithImpl<$Res, $Val extends SalaryRunModel>
    implements $SalaryRunModelCopyWith<$Res> {
  _$SalaryRunModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of SalaryRunModel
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
abstract class _$$SalaryRunModelImplCopyWith<$Res>
    implements $SalaryRunModelCopyWith<$Res> {
  factory _$$SalaryRunModelImplCopyWith(_$SalaryRunModelImpl value,
          $Res Function(_$SalaryRunModelImpl) then) =
      __$$SalaryRunModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {String id,
      @JsonKey(name: 'net_salary') double netSalary,
      @JsonKey(name: 'created_at') DateTime createdAt,
      @JsonKey(name: 'staff_id') String staffId,
      int month,
      int year});
}

/// @nodoc
class __$$SalaryRunModelImplCopyWithImpl<$Res>
    extends _$SalaryRunModelCopyWithImpl<$Res, _$SalaryRunModelImpl>
    implements _$$SalaryRunModelImplCopyWith<$Res> {
  __$$SalaryRunModelImplCopyWithImpl(
      _$SalaryRunModelImpl _value, $Res Function(_$SalaryRunModelImpl) _then)
      : super(_value, _then);

  /// Create a copy of SalaryRunModel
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
    return _then(_$SalaryRunModelImpl(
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
@JsonSerializable()
class _$SalaryRunModelImpl extends _SalaryRunModel {
  const _$SalaryRunModelImpl(
      {required this.id,
      @JsonKey(name: 'net_salary') required this.netSalary,
      @JsonKey(name: 'created_at') required this.createdAt,
      @JsonKey(name: 'staff_id') required this.staffId,
      required this.month,
      required this.year})
      : super._();

  factory _$SalaryRunModelImpl.fromJson(Map<String, dynamic> json) =>
      _$$SalaryRunModelImplFromJson(json);

  @override
  final String id;
  @override
  @JsonKey(name: 'net_salary')
  final double netSalary;
  @override
  @JsonKey(name: 'created_at')
  final DateTime createdAt;
  @override
  @JsonKey(name: 'staff_id')
  final String staffId;
  @override
  final int month;
  @override
  final int year;

  @override
  String toString() {
    return 'SalaryRunModel(id: $id, netSalary: $netSalary, createdAt: $createdAt, staffId: $staffId, month: $month, year: $year)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$SalaryRunModelImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.netSalary, netSalary) ||
                other.netSalary == netSalary) &&
            (identical(other.createdAt, createdAt) ||
                other.createdAt == createdAt) &&
            (identical(other.staffId, staffId) || other.staffId == staffId) &&
            (identical(other.month, month) || other.month == month) &&
            (identical(other.year, year) || other.year == year));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode =>
      Object.hash(runtimeType, id, netSalary, createdAt, staffId, month, year);

  /// Create a copy of SalaryRunModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$SalaryRunModelImplCopyWith<_$SalaryRunModelImpl> get copyWith =>
      __$$SalaryRunModelImplCopyWithImpl<_$SalaryRunModelImpl>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$SalaryRunModelImplToJson(
      this,
    );
  }
}

abstract class _SalaryRunModel extends SalaryRunModel {
  const factory _SalaryRunModel(
      {required final String id,
      @JsonKey(name: 'net_salary') required final double netSalary,
      @JsonKey(name: 'created_at') required final DateTime createdAt,
      @JsonKey(name: 'staff_id') required final String staffId,
      required final int month,
      required final int year}) = _$SalaryRunModelImpl;
  const _SalaryRunModel._() : super._();

  factory _SalaryRunModel.fromJson(Map<String, dynamic> json) =
      _$SalaryRunModelImpl.fromJson;

  @override
  String get id;
  @override
  @JsonKey(name: 'net_salary')
  double get netSalary;
  @override
  @JsonKey(name: 'created_at')
  DateTime get createdAt;
  @override
  @JsonKey(name: 'staff_id')
  String get staffId;
  @override
  int get month;
  @override
  int get year;

  /// Create a copy of SalaryRunModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$SalaryRunModelImplCopyWith<_$SalaryRunModelImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
