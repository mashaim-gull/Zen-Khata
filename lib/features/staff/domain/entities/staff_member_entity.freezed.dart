// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'staff_member_entity.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

/// @nodoc
mixin _$StaffMemberEntity {
  String get id => throw _privateConstructorUsedError;
  String get businessId => throw _privateConstructorUsedError;
  DateTime get createdAt => throw _privateConstructorUsedError;
  String get name => throw _privateConstructorUsedError;
  String get phone => throw _privateConstructorUsedError;
  double get salary => throw _privateConstructorUsedError;
  DateTime get joiningDate => throw _privateConstructorUsedError;
  bool get isActive => throw _privateConstructorUsedError;

  /// Create a copy of StaffMemberEntity
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $StaffMemberEntityCopyWith<StaffMemberEntity> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $StaffMemberEntityCopyWith<$Res> {
  factory $StaffMemberEntityCopyWith(
          StaffMemberEntity value, $Res Function(StaffMemberEntity) then) =
      _$StaffMemberEntityCopyWithImpl<$Res, StaffMemberEntity>;
  @useResult
  $Res call(
      {String id,
      String businessId,
      DateTime createdAt,
      String name,
      String phone,
      double salary,
      DateTime joiningDate,
      bool isActive});
}

/// @nodoc
class _$StaffMemberEntityCopyWithImpl<$Res, $Val extends StaffMemberEntity>
    implements $StaffMemberEntityCopyWith<$Res> {
  _$StaffMemberEntityCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of StaffMemberEntity
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? businessId = null,
    Object? createdAt = null,
    Object? name = null,
    Object? phone = null,
    Object? salary = null,
    Object? joiningDate = null,
    Object? isActive = null,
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
      createdAt: null == createdAt
          ? _value.createdAt
          : createdAt // ignore: cast_nullable_to_non_nullable
              as DateTime,
      name: null == name
          ? _value.name
          : name // ignore: cast_nullable_to_non_nullable
              as String,
      phone: null == phone
          ? _value.phone
          : phone // ignore: cast_nullable_to_non_nullable
              as String,
      salary: null == salary
          ? _value.salary
          : salary // ignore: cast_nullable_to_non_nullable
              as double,
      joiningDate: null == joiningDate
          ? _value.joiningDate
          : joiningDate // ignore: cast_nullable_to_non_nullable
              as DateTime,
      isActive: null == isActive
          ? _value.isActive
          : isActive // ignore: cast_nullable_to_non_nullable
              as bool,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$StaffMemberEntityImplCopyWith<$Res>
    implements $StaffMemberEntityCopyWith<$Res> {
  factory _$$StaffMemberEntityImplCopyWith(_$StaffMemberEntityImpl value,
          $Res Function(_$StaffMemberEntityImpl) then) =
      __$$StaffMemberEntityImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {String id,
      String businessId,
      DateTime createdAt,
      String name,
      String phone,
      double salary,
      DateTime joiningDate,
      bool isActive});
}

/// @nodoc
class __$$StaffMemberEntityImplCopyWithImpl<$Res>
    extends _$StaffMemberEntityCopyWithImpl<$Res, _$StaffMemberEntityImpl>
    implements _$$StaffMemberEntityImplCopyWith<$Res> {
  __$$StaffMemberEntityImplCopyWithImpl(_$StaffMemberEntityImpl _value,
      $Res Function(_$StaffMemberEntityImpl) _then)
      : super(_value, _then);

  /// Create a copy of StaffMemberEntity
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? businessId = null,
    Object? createdAt = null,
    Object? name = null,
    Object? phone = null,
    Object? salary = null,
    Object? joiningDate = null,
    Object? isActive = null,
  }) {
    return _then(_$StaffMemberEntityImpl(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      businessId: null == businessId
          ? _value.businessId
          : businessId // ignore: cast_nullable_to_non_nullable
              as String,
      createdAt: null == createdAt
          ? _value.createdAt
          : createdAt // ignore: cast_nullable_to_non_nullable
              as DateTime,
      name: null == name
          ? _value.name
          : name // ignore: cast_nullable_to_non_nullable
              as String,
      phone: null == phone
          ? _value.phone
          : phone // ignore: cast_nullable_to_non_nullable
              as String,
      salary: null == salary
          ? _value.salary
          : salary // ignore: cast_nullable_to_non_nullable
              as double,
      joiningDate: null == joiningDate
          ? _value.joiningDate
          : joiningDate // ignore: cast_nullable_to_non_nullable
              as DateTime,
      isActive: null == isActive
          ? _value.isActive
          : isActive // ignore: cast_nullable_to_non_nullable
              as bool,
    ));
  }
}

/// @nodoc

class _$StaffMemberEntityImpl implements _StaffMemberEntity {
  const _$StaffMemberEntityImpl(
      {required this.id,
      required this.businessId,
      required this.createdAt,
      required this.name,
      required this.phone,
      required this.salary,
      required this.joiningDate,
      required this.isActive});

  @override
  final String id;
  @override
  final String businessId;
  @override
  final DateTime createdAt;
  @override
  final String name;
  @override
  final String phone;
  @override
  final double salary;
  @override
  final DateTime joiningDate;
  @override
  final bool isActive;

  @override
  String toString() {
    return 'StaffMemberEntity(id: $id, businessId: $businessId, createdAt: $createdAt, name: $name, phone: $phone, salary: $salary, joiningDate: $joiningDate, isActive: $isActive)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$StaffMemberEntityImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.businessId, businessId) ||
                other.businessId == businessId) &&
            (identical(other.createdAt, createdAt) ||
                other.createdAt == createdAt) &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.phone, phone) || other.phone == phone) &&
            (identical(other.salary, salary) || other.salary == salary) &&
            (identical(other.joiningDate, joiningDate) ||
                other.joiningDate == joiningDate) &&
            (identical(other.isActive, isActive) ||
                other.isActive == isActive));
  }

  @override
  int get hashCode => Object.hash(runtimeType, id, businessId, createdAt, name,
      phone, salary, joiningDate, isActive);

  /// Create a copy of StaffMemberEntity
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$StaffMemberEntityImplCopyWith<_$StaffMemberEntityImpl> get copyWith =>
      __$$StaffMemberEntityImplCopyWithImpl<_$StaffMemberEntityImpl>(
          this, _$identity);
}

abstract class _StaffMemberEntity implements StaffMemberEntity {
  const factory _StaffMemberEntity(
      {required final String id,
      required final String businessId,
      required final DateTime createdAt,
      required final String name,
      required final String phone,
      required final double salary,
      required final DateTime joiningDate,
      required final bool isActive}) = _$StaffMemberEntityImpl;

  @override
  String get id;
  @override
  String get businessId;
  @override
  DateTime get createdAt;
  @override
  String get name;
  @override
  String get phone;
  @override
  double get salary;
  @override
  DateTime get joiningDate;
  @override
  bool get isActive;

  /// Create a copy of StaffMemberEntity
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$StaffMemberEntityImplCopyWith<_$StaffMemberEntityImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
