// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'expense_category_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

ExpenseCategoryModel _$ExpenseCategoryModelFromJson(Map<String, dynamic> json) {
  return _ExpenseCategoryModel.fromJson(json);
}

/// @nodoc
mixin _$ExpenseCategoryModel {
  String get id => throw _privateConstructorUsedError;
  @JsonKey(name: 'business_id')
  String get businessId => throw _privateConstructorUsedError;
  String get name => throw _privateConstructorUsedError;
  @JsonKey(name: 'created_at')
  DateTime get createdAt => throw _privateConstructorUsedError;

  /// Serializes this ExpenseCategoryModel to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of ExpenseCategoryModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $ExpenseCategoryModelCopyWith<ExpenseCategoryModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $ExpenseCategoryModelCopyWith<$Res> {
  factory $ExpenseCategoryModelCopyWith(ExpenseCategoryModel value,
          $Res Function(ExpenseCategoryModel) then) =
      _$ExpenseCategoryModelCopyWithImpl<$Res, ExpenseCategoryModel>;
  @useResult
  $Res call(
      {String id,
      @JsonKey(name: 'business_id') String businessId,
      String name,
      @JsonKey(name: 'created_at') DateTime createdAt});
}

/// @nodoc
class _$ExpenseCategoryModelCopyWithImpl<$Res,
        $Val extends ExpenseCategoryModel>
    implements $ExpenseCategoryModelCopyWith<$Res> {
  _$ExpenseCategoryModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of ExpenseCategoryModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? businessId = null,
    Object? name = null,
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
      createdAt: null == createdAt
          ? _value.createdAt
          : createdAt // ignore: cast_nullable_to_non_nullable
              as DateTime,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$ExpenseCategoryModelImplCopyWith<$Res>
    implements $ExpenseCategoryModelCopyWith<$Res> {
  factory _$$ExpenseCategoryModelImplCopyWith(_$ExpenseCategoryModelImpl value,
          $Res Function(_$ExpenseCategoryModelImpl) then) =
      __$$ExpenseCategoryModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {String id,
      @JsonKey(name: 'business_id') String businessId,
      String name,
      @JsonKey(name: 'created_at') DateTime createdAt});
}

/// @nodoc
class __$$ExpenseCategoryModelImplCopyWithImpl<$Res>
    extends _$ExpenseCategoryModelCopyWithImpl<$Res, _$ExpenseCategoryModelImpl>
    implements _$$ExpenseCategoryModelImplCopyWith<$Res> {
  __$$ExpenseCategoryModelImplCopyWithImpl(_$ExpenseCategoryModelImpl _value,
      $Res Function(_$ExpenseCategoryModelImpl) _then)
      : super(_value, _then);

  /// Create a copy of ExpenseCategoryModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? businessId = null,
    Object? name = null,
    Object? createdAt = null,
  }) {
    return _then(_$ExpenseCategoryModelImpl(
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
      createdAt: null == createdAt
          ? _value.createdAt
          : createdAt // ignore: cast_nullable_to_non_nullable
              as DateTime,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$ExpenseCategoryModelImpl extends _ExpenseCategoryModel {
  const _$ExpenseCategoryModelImpl(
      {required this.id,
      @JsonKey(name: 'business_id') required this.businessId,
      required this.name,
      @JsonKey(name: 'created_at') required this.createdAt})
      : super._();

  factory _$ExpenseCategoryModelImpl.fromJson(Map<String, dynamic> json) =>
      _$$ExpenseCategoryModelImplFromJson(json);

  @override
  final String id;
  @override
  @JsonKey(name: 'business_id')
  final String businessId;
  @override
  final String name;
  @override
  @JsonKey(name: 'created_at')
  final DateTime createdAt;

  @override
  String toString() {
    return 'ExpenseCategoryModel(id: $id, businessId: $businessId, name: $name, createdAt: $createdAt)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$ExpenseCategoryModelImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.businessId, businessId) ||
                other.businessId == businessId) &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.createdAt, createdAt) ||
                other.createdAt == createdAt));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, id, businessId, name, createdAt);

  /// Create a copy of ExpenseCategoryModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$ExpenseCategoryModelImplCopyWith<_$ExpenseCategoryModelImpl>
      get copyWith =>
          __$$ExpenseCategoryModelImplCopyWithImpl<_$ExpenseCategoryModelImpl>(
              this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$ExpenseCategoryModelImplToJson(
      this,
    );
  }
}

abstract class _ExpenseCategoryModel extends ExpenseCategoryModel {
  const factory _ExpenseCategoryModel(
          {required final String id,
          @JsonKey(name: 'business_id') required final String businessId,
          required final String name,
          @JsonKey(name: 'created_at') required final DateTime createdAt}) =
      _$ExpenseCategoryModelImpl;
  const _ExpenseCategoryModel._() : super._();

  factory _ExpenseCategoryModel.fromJson(Map<String, dynamic> json) =
      _$ExpenseCategoryModelImpl.fromJson;

  @override
  String get id;
  @override
  @JsonKey(name: 'business_id')
  String get businessId;
  @override
  String get name;
  @override
  @JsonKey(name: 'created_at')
  DateTime get createdAt;

  /// Create a copy of ExpenseCategoryModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$ExpenseCategoryModelImplCopyWith<_$ExpenseCategoryModelImpl>
      get copyWith => throw _privateConstructorUsedError;
}
