// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'staff_member_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

StaffMemberModel _$StaffMemberModelFromJson(Map<String, dynamic> json) {
  return _StaffMemberModel.fromJson(json);
}

/// @nodoc
mixin _$StaffMemberModel {
  String get id => throw _privateConstructorUsedError;
  @JsonKey(name: 'business_id')
  String get businessId => throw _privateConstructorUsedError;
  @JsonKey(name: 'created_at')
  DateTime get createdAt => throw _privateConstructorUsedError;
  String get name => throw _privateConstructorUsedError;
  String get phone => throw _privateConstructorUsedError;
  double get salary => throw _privateConstructorUsedError;
  @JsonKey(name: 'joining_date')
  DateTime get joiningDate => throw _privateConstructorUsedError;
  @JsonKey(name: 'is_active')
  bool get isActive => throw _privateConstructorUsedError;

  /// Serializes this StaffMemberModel to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of StaffMemberModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $StaffMemberModelCopyWith<StaffMemberModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $StaffMemberModelCopyWith<$Res> {
  factory $StaffMemberModelCopyWith(
          StaffMemberModel value, $Res Function(StaffMemberModel) then) =
      _$StaffMemberModelCopyWithImpl<$Res, StaffMemberModel>;
  @useResult
  $Res call(
      {String id,
      @JsonKey(name: 'business_id') String businessId,
      @JsonKey(name: 'created_at') DateTime createdAt,
      String name,
      String phone,
      double salary,
      @JsonKey(name: 'joining_date') DateTime joiningDate,
      @JsonKey(name: 'is_active') bool isActive});
}

/// @nodoc
class _$StaffMemberModelCopyWithImpl<$Res, $Val extends StaffMemberModel>
    implements $StaffMemberModelCopyWith<$Res> {
  _$StaffMemberModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of StaffMemberModel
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
abstract class _$$StaffMemberModelImplCopyWith<$Res>
    implements $StaffMemberModelCopyWith<$Res> {
  factory _$$StaffMemberModelImplCopyWith(_$StaffMemberModelImpl value,
          $Res Function(_$StaffMemberModelImpl) then) =
      __$$StaffMemberModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {String id,
      @JsonKey(name: 'business_id') String businessId,
      @JsonKey(name: 'created_at') DateTime createdAt,
      String name,
      String phone,
      double salary,
      @JsonKey(name: 'joining_date') DateTime joiningDate,
      @JsonKey(name: 'is_active') bool isActive});
}

/// @nodoc
class __$$StaffMemberModelImplCopyWithImpl<$Res>
    extends _$StaffMemberModelCopyWithImpl<$Res, _$StaffMemberModelImpl>
    implements _$$StaffMemberModelImplCopyWith<$Res> {
  __$$StaffMemberModelImplCopyWithImpl(_$StaffMemberModelImpl _value,
      $Res Function(_$StaffMemberModelImpl) _then)
      : super(_value, _then);

  /// Create a copy of StaffMemberModel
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
    return _then(_$StaffMemberModelImpl(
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
@JsonSerializable()
class _$StaffMemberModelImpl extends _StaffMemberModel {
  const _$StaffMemberModelImpl(
      {required this.id,
      @JsonKey(name: 'business_id') required this.businessId,
      @JsonKey(name: 'created_at') required this.createdAt,
      required this.name,
      required this.phone,
      required this.salary,
      @JsonKey(name: 'joining_date') required this.joiningDate,
      @JsonKey(name: 'is_active') required this.isActive})
      : super._();

  factory _$StaffMemberModelImpl.fromJson(Map<String, dynamic> json) =>
      _$$StaffMemberModelImplFromJson(json);

  @override
  final String id;
  @override
  @JsonKey(name: 'business_id')
  final String businessId;
  @override
  @JsonKey(name: 'created_at')
  final DateTime createdAt;
  @override
  final String name;
  @override
  final String phone;
  @override
  final double salary;
  @override
  @JsonKey(name: 'joining_date')
  final DateTime joiningDate;
  @override
  @JsonKey(name: 'is_active')
  final bool isActive;

  @override
  String toString() {
    return 'StaffMemberModel(id: $id, businessId: $businessId, createdAt: $createdAt, name: $name, phone: $phone, salary: $salary, joiningDate: $joiningDate, isActive: $isActive)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$StaffMemberModelImpl &&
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

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, id, businessId, createdAt, name,
      phone, salary, joiningDate, isActive);

  /// Create a copy of StaffMemberModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$StaffMemberModelImplCopyWith<_$StaffMemberModelImpl> get copyWith =>
      __$$StaffMemberModelImplCopyWithImpl<_$StaffMemberModelImpl>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$StaffMemberModelImplToJson(
      this,
    );
  }
}

abstract class _StaffMemberModel extends StaffMemberModel {
  const factory _StaffMemberModel(
          {required final String id,
          @JsonKey(name: 'business_id') required final String businessId,
          @JsonKey(name: 'created_at') required final DateTime createdAt,
          required final String name,
          required final String phone,
          required final double salary,
          @JsonKey(name: 'joining_date') required final DateTime joiningDate,
          @JsonKey(name: 'is_active') required final bool isActive}) =
      _$StaffMemberModelImpl;
  const _StaffMemberModel._() : super._();

  factory _StaffMemberModel.fromJson(Map<String, dynamic> json) =
      _$StaffMemberModelImpl.fromJson;

  @override
  String get id;
  @override
  @JsonKey(name: 'business_id')
  String get businessId;
  @override
  @JsonKey(name: 'created_at')
  DateTime get createdAt;
  @override
  String get name;
  @override
  String get phone;
  @override
  double get salary;
  @override
  @JsonKey(name: 'joining_date')
  DateTime get joiningDate;
  @override
  @JsonKey(name: 'is_active')
  bool get isActive;

  /// Create a copy of StaffMemberModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$StaffMemberModelImplCopyWith<_$StaffMemberModelImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
