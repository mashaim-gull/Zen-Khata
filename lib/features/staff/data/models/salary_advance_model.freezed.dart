// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'salary_advance_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

SalaryAdvanceModel _$SalaryAdvanceModelFromJson(Map<String, dynamic> json) {
  return _SalaryAdvanceModel.fromJson(json);
}

/// @nodoc
mixin _$SalaryAdvanceModel {
  String get id => throw _privateConstructorUsedError;
  double get amount => throw _privateConstructorUsedError;
  @JsonKey(name: 'created_at')
  DateTime get createdAt => throw _privateConstructorUsedError;
  @JsonKey(name: 'staff_id')
  String get staffId => throw _privateConstructorUsedError;
  @JsonKey(name: 'advance_date')
  DateTime get advanceDate => throw _privateConstructorUsedError;

  /// Serializes this SalaryAdvanceModel to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of SalaryAdvanceModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $SalaryAdvanceModelCopyWith<SalaryAdvanceModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $SalaryAdvanceModelCopyWith<$Res> {
  factory $SalaryAdvanceModelCopyWith(
          SalaryAdvanceModel value, $Res Function(SalaryAdvanceModel) then) =
      _$SalaryAdvanceModelCopyWithImpl<$Res, SalaryAdvanceModel>;
  @useResult
  $Res call(
      {String id,
      double amount,
      @JsonKey(name: 'created_at') DateTime createdAt,
      @JsonKey(name: 'staff_id') String staffId,
      @JsonKey(name: 'advance_date') DateTime advanceDate});
}

/// @nodoc
class _$SalaryAdvanceModelCopyWithImpl<$Res, $Val extends SalaryAdvanceModel>
    implements $SalaryAdvanceModelCopyWith<$Res> {
  _$SalaryAdvanceModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of SalaryAdvanceModel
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
abstract class _$$SalaryAdvanceModelImplCopyWith<$Res>
    implements $SalaryAdvanceModelCopyWith<$Res> {
  factory _$$SalaryAdvanceModelImplCopyWith(_$SalaryAdvanceModelImpl value,
          $Res Function(_$SalaryAdvanceModelImpl) then) =
      __$$SalaryAdvanceModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {String id,
      double amount,
      @JsonKey(name: 'created_at') DateTime createdAt,
      @JsonKey(name: 'staff_id') String staffId,
      @JsonKey(name: 'advance_date') DateTime advanceDate});
}

/// @nodoc
class __$$SalaryAdvanceModelImplCopyWithImpl<$Res>
    extends _$SalaryAdvanceModelCopyWithImpl<$Res, _$SalaryAdvanceModelImpl>
    implements _$$SalaryAdvanceModelImplCopyWith<$Res> {
  __$$SalaryAdvanceModelImplCopyWithImpl(_$SalaryAdvanceModelImpl _value,
      $Res Function(_$SalaryAdvanceModelImpl) _then)
      : super(_value, _then);

  /// Create a copy of SalaryAdvanceModel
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
    return _then(_$SalaryAdvanceModelImpl(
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
@JsonSerializable()
class _$SalaryAdvanceModelImpl extends _SalaryAdvanceModel {
  const _$SalaryAdvanceModelImpl(
      {required this.id,
      required this.amount,
      @JsonKey(name: 'created_at') required this.createdAt,
      @JsonKey(name: 'staff_id') required this.staffId,
      @JsonKey(name: 'advance_date') required this.advanceDate})
      : super._();

  factory _$SalaryAdvanceModelImpl.fromJson(Map<String, dynamic> json) =>
      _$$SalaryAdvanceModelImplFromJson(json);

  @override
  final String id;
  @override
  final double amount;
  @override
  @JsonKey(name: 'created_at')
  final DateTime createdAt;
  @override
  @JsonKey(name: 'staff_id')
  final String staffId;
  @override
  @JsonKey(name: 'advance_date')
  final DateTime advanceDate;

  @override
  String toString() {
    return 'SalaryAdvanceModel(id: $id, amount: $amount, createdAt: $createdAt, staffId: $staffId, advanceDate: $advanceDate)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$SalaryAdvanceModelImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.amount, amount) || other.amount == amount) &&
            (identical(other.createdAt, createdAt) ||
                other.createdAt == createdAt) &&
            (identical(other.staffId, staffId) || other.staffId == staffId) &&
            (identical(other.advanceDate, advanceDate) ||
                other.advanceDate == advanceDate));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode =>
      Object.hash(runtimeType, id, amount, createdAt, staffId, advanceDate);

  /// Create a copy of SalaryAdvanceModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$SalaryAdvanceModelImplCopyWith<_$SalaryAdvanceModelImpl> get copyWith =>
      __$$SalaryAdvanceModelImplCopyWithImpl<_$SalaryAdvanceModelImpl>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$SalaryAdvanceModelImplToJson(
      this,
    );
  }
}

abstract class _SalaryAdvanceModel extends SalaryAdvanceModel {
  const factory _SalaryAdvanceModel(
          {required final String id,
          required final double amount,
          @JsonKey(name: 'created_at') required final DateTime createdAt,
          @JsonKey(name: 'staff_id') required final String staffId,
          @JsonKey(name: 'advance_date') required final DateTime advanceDate}) =
      _$SalaryAdvanceModelImpl;
  const _SalaryAdvanceModel._() : super._();

  factory _SalaryAdvanceModel.fromJson(Map<String, dynamic> json) =
      _$SalaryAdvanceModelImpl.fromJson;

  @override
  String get id;
  @override
  double get amount;
  @override
  @JsonKey(name: 'created_at')
  DateTime get createdAt;
  @override
  @JsonKey(name: 'staff_id')
  String get staffId;
  @override
  @JsonKey(name: 'advance_date')
  DateTime get advanceDate;

  /// Create a copy of SalaryAdvanceModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$SalaryAdvanceModelImplCopyWith<_$SalaryAdvanceModelImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
