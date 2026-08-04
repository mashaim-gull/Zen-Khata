// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'salary_run_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$SalaryRunModelImpl _$$SalaryRunModelImplFromJson(Map<String, dynamic> json) =>
    _$SalaryRunModelImpl(
      id: json['id'] as String,
      netSalary: (json['net_salary'] as num).toDouble(),
      createdAt: DateTime.parse(json['created_at'] as String),
      staffId: json['staff_id'] as String,
      month: (json['month'] as num).toInt(),
      year: (json['year'] as num).toInt(),
    );

Map<String, dynamic> _$$SalaryRunModelImplToJson(
        _$SalaryRunModelImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'net_salary': instance.netSalary,
      'created_at': instance.createdAt.toIso8601String(),
      'staff_id': instance.staffId,
      'month': instance.month,
      'year': instance.year,
    };
