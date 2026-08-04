// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'salary_advance_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$SalaryAdvanceModelImpl _$$SalaryAdvanceModelImplFromJson(
        Map<String, dynamic> json) =>
    _$SalaryAdvanceModelImpl(
      id: json['id'] as String,
      amount: (json['amount'] as num).toDouble(),
      createdAt: DateTime.parse(json['created_at'] as String),
      staffId: json['staff_id'] as String,
      advanceDate: DateTime.parse(json['advance_date'] as String),
    );

Map<String, dynamic> _$$SalaryAdvanceModelImplToJson(
        _$SalaryAdvanceModelImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'amount': instance.amount,
      'created_at': instance.createdAt.toIso8601String(),
      'staff_id': instance.staffId,
      'advance_date': instance.advanceDate.toIso8601String(),
    };
