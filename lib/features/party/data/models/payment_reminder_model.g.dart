// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'payment_reminder_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$PaymentReminderModelImpl _$$PaymentReminderModelImplFromJson(
        Map<String, dynamic> json) =>
    _$PaymentReminderModelImpl(
      id: json['id'] as String,
      partyId: json['party_id'] as String,
      businessId: json['business_id'] as String,
      dueDate: DateTime.parse(json['due_date'] as String),
      title: json['title'] as String,
      message: json['message'] as String?,
      status: json['status'] as String,
      createdAt: DateTime.parse(json['created_at'] as String),
      updatedAt: DateTime.parse(json['updated_at'] as String),
    );

Map<String, dynamic> _$$PaymentReminderModelImplToJson(
        _$PaymentReminderModelImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'party_id': instance.partyId,
      'business_id': instance.businessId,
      'due_date': instance.dueDate.toIso8601String(),
      'title': instance.title,
      'message': instance.message,
      'status': instance.status,
      'created_at': instance.createdAt.toIso8601String(),
      'updated_at': instance.updatedAt.toIso8601String(),
    };
