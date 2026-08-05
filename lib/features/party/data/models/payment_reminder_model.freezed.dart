// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'payment_reminder_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

PaymentReminderModel _$PaymentReminderModelFromJson(Map<String, dynamic> json) {
  return _PaymentReminderModel.fromJson(json);
}

/// @nodoc
mixin _$PaymentReminderModel {
  String get id => throw _privateConstructorUsedError;
  @JsonKey(name: 'party_id')
  String get partyId => throw _privateConstructorUsedError;
  @JsonKey(name: 'business_id')
  String get businessId => throw _privateConstructorUsedError;
  @JsonKey(name: 'due_date')
  DateTime get dueDate => throw _privateConstructorUsedError;
  String get title => throw _privateConstructorUsedError;
  String? get message => throw _privateConstructorUsedError;
  String get status => throw _privateConstructorUsedError;
  @JsonKey(name: 'created_at')
  DateTime get createdAt => throw _privateConstructorUsedError;
  @JsonKey(name: 'updated_at')
  DateTime get updatedAt => throw _privateConstructorUsedError;

  /// Serializes this PaymentReminderModel to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of PaymentReminderModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $PaymentReminderModelCopyWith<PaymentReminderModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $PaymentReminderModelCopyWith<$Res> {
  factory $PaymentReminderModelCopyWith(PaymentReminderModel value,
          $Res Function(PaymentReminderModel) then) =
      _$PaymentReminderModelCopyWithImpl<$Res, PaymentReminderModel>;
  @useResult
  $Res call(
      {String id,
      @JsonKey(name: 'party_id') String partyId,
      @JsonKey(name: 'business_id') String businessId,
      @JsonKey(name: 'due_date') DateTime dueDate,
      String title,
      String? message,
      String status,
      @JsonKey(name: 'created_at') DateTime createdAt,
      @JsonKey(name: 'updated_at') DateTime updatedAt});
}

/// @nodoc
class _$PaymentReminderModelCopyWithImpl<$Res,
        $Val extends PaymentReminderModel>
    implements $PaymentReminderModelCopyWith<$Res> {
  _$PaymentReminderModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of PaymentReminderModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? partyId = null,
    Object? businessId = null,
    Object? dueDate = null,
    Object? title = null,
    Object? message = freezed,
    Object? status = null,
    Object? createdAt = null,
    Object? updatedAt = null,
  }) {
    return _then(_value.copyWith(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      partyId: null == partyId
          ? _value.partyId
          : partyId // ignore: cast_nullable_to_non_nullable
              as String,
      businessId: null == businessId
          ? _value.businessId
          : businessId // ignore: cast_nullable_to_non_nullable
              as String,
      dueDate: null == dueDate
          ? _value.dueDate
          : dueDate // ignore: cast_nullable_to_non_nullable
              as DateTime,
      title: null == title
          ? _value.title
          : title // ignore: cast_nullable_to_non_nullable
              as String,
      message: freezed == message
          ? _value.message
          : message // ignore: cast_nullable_to_non_nullable
              as String?,
      status: null == status
          ? _value.status
          : status // ignore: cast_nullable_to_non_nullable
              as String,
      createdAt: null == createdAt
          ? _value.createdAt
          : createdAt // ignore: cast_nullable_to_non_nullable
              as DateTime,
      updatedAt: null == updatedAt
          ? _value.updatedAt
          : updatedAt // ignore: cast_nullable_to_non_nullable
              as DateTime,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$PaymentReminderModelImplCopyWith<$Res>
    implements $PaymentReminderModelCopyWith<$Res> {
  factory _$$PaymentReminderModelImplCopyWith(_$PaymentReminderModelImpl value,
          $Res Function(_$PaymentReminderModelImpl) then) =
      __$$PaymentReminderModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {String id,
      @JsonKey(name: 'party_id') String partyId,
      @JsonKey(name: 'business_id') String businessId,
      @JsonKey(name: 'due_date') DateTime dueDate,
      String title,
      String? message,
      String status,
      @JsonKey(name: 'created_at') DateTime createdAt,
      @JsonKey(name: 'updated_at') DateTime updatedAt});
}

/// @nodoc
class __$$PaymentReminderModelImplCopyWithImpl<$Res>
    extends _$PaymentReminderModelCopyWithImpl<$Res, _$PaymentReminderModelImpl>
    implements _$$PaymentReminderModelImplCopyWith<$Res> {
  __$$PaymentReminderModelImplCopyWithImpl(_$PaymentReminderModelImpl _value,
      $Res Function(_$PaymentReminderModelImpl) _then)
      : super(_value, _then);

  /// Create a copy of PaymentReminderModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? partyId = null,
    Object? businessId = null,
    Object? dueDate = null,
    Object? title = null,
    Object? message = freezed,
    Object? status = null,
    Object? createdAt = null,
    Object? updatedAt = null,
  }) {
    return _then(_$PaymentReminderModelImpl(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      partyId: null == partyId
          ? _value.partyId
          : partyId // ignore: cast_nullable_to_non_nullable
              as String,
      businessId: null == businessId
          ? _value.businessId
          : businessId // ignore: cast_nullable_to_non_nullable
              as String,
      dueDate: null == dueDate
          ? _value.dueDate
          : dueDate // ignore: cast_nullable_to_non_nullable
              as DateTime,
      title: null == title
          ? _value.title
          : title // ignore: cast_nullable_to_non_nullable
              as String,
      message: freezed == message
          ? _value.message
          : message // ignore: cast_nullable_to_non_nullable
              as String?,
      status: null == status
          ? _value.status
          : status // ignore: cast_nullable_to_non_nullable
              as String,
      createdAt: null == createdAt
          ? _value.createdAt
          : createdAt // ignore: cast_nullable_to_non_nullable
              as DateTime,
      updatedAt: null == updatedAt
          ? _value.updatedAt
          : updatedAt // ignore: cast_nullable_to_non_nullable
              as DateTime,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$PaymentReminderModelImpl implements _PaymentReminderModel {
  const _$PaymentReminderModelImpl(
      {required this.id,
      @JsonKey(name: 'party_id') required this.partyId,
      @JsonKey(name: 'business_id') required this.businessId,
      @JsonKey(name: 'due_date') required this.dueDate,
      required this.title,
      this.message,
      required this.status,
      @JsonKey(name: 'created_at') required this.createdAt,
      @JsonKey(name: 'updated_at') required this.updatedAt});

  factory _$PaymentReminderModelImpl.fromJson(Map<String, dynamic> json) =>
      _$$PaymentReminderModelImplFromJson(json);

  @override
  final String id;
  @override
  @JsonKey(name: 'party_id')
  final String partyId;
  @override
  @JsonKey(name: 'business_id')
  final String businessId;
  @override
  @JsonKey(name: 'due_date')
  final DateTime dueDate;
  @override
  final String title;
  @override
  final String? message;
  @override
  final String status;
  @override
  @JsonKey(name: 'created_at')
  final DateTime createdAt;
  @override
  @JsonKey(name: 'updated_at')
  final DateTime updatedAt;

  @override
  String toString() {
    return 'PaymentReminderModel(id: $id, partyId: $partyId, businessId: $businessId, dueDate: $dueDate, title: $title, message: $message, status: $status, createdAt: $createdAt, updatedAt: $updatedAt)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$PaymentReminderModelImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.partyId, partyId) || other.partyId == partyId) &&
            (identical(other.businessId, businessId) ||
                other.businessId == businessId) &&
            (identical(other.dueDate, dueDate) || other.dueDate == dueDate) &&
            (identical(other.title, title) || other.title == title) &&
            (identical(other.message, message) || other.message == message) &&
            (identical(other.status, status) || other.status == status) &&
            (identical(other.createdAt, createdAt) ||
                other.createdAt == createdAt) &&
            (identical(other.updatedAt, updatedAt) ||
                other.updatedAt == updatedAt));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, id, partyId, businessId, dueDate,
      title, message, status, createdAt, updatedAt);

  /// Create a copy of PaymentReminderModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$PaymentReminderModelImplCopyWith<_$PaymentReminderModelImpl>
      get copyWith =>
          __$$PaymentReminderModelImplCopyWithImpl<_$PaymentReminderModelImpl>(
              this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$PaymentReminderModelImplToJson(
      this,
    );
  }
}

abstract class _PaymentReminderModel implements PaymentReminderModel {
  const factory _PaymentReminderModel(
          {required final String id,
          @JsonKey(name: 'party_id') required final String partyId,
          @JsonKey(name: 'business_id') required final String businessId,
          @JsonKey(name: 'due_date') required final DateTime dueDate,
          required final String title,
          final String? message,
          required final String status,
          @JsonKey(name: 'created_at') required final DateTime createdAt,
          @JsonKey(name: 'updated_at') required final DateTime updatedAt}) =
      _$PaymentReminderModelImpl;

  factory _PaymentReminderModel.fromJson(Map<String, dynamic> json) =
      _$PaymentReminderModelImpl.fromJson;

  @override
  String get id;
  @override
  @JsonKey(name: 'party_id')
  String get partyId;
  @override
  @JsonKey(name: 'business_id')
  String get businessId;
  @override
  @JsonKey(name: 'due_date')
  DateTime get dueDate;
  @override
  String get title;
  @override
  String? get message;
  @override
  String get status;
  @override
  @JsonKey(name: 'created_at')
  DateTime get createdAt;
  @override
  @JsonKey(name: 'updated_at')
  DateTime get updatedAt;

  /// Create a copy of PaymentReminderModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$PaymentReminderModelImplCopyWith<_$PaymentReminderModelImpl>
      get copyWith => throw _privateConstructorUsedError;
}
