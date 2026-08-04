// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'staff_member_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$StaffMemberModelImpl _$$StaffMemberModelImplFromJson(
        Map<String, dynamic> json) =>
    _$StaffMemberModelImpl(
      id: json['id'] as String,
      businessId: json['business_id'] as String,
      createdAt: DateTime.parse(json['created_at'] as String),
      name: json['name'] as String,
      phone: json['phone'] as String,
      salary: (json['salary'] as num).toDouble(),
      joiningDate: DateTime.parse(json['joining_date'] as String),
      isActive: json['is_active'] as bool,
    );

Map<String, dynamic> _$$StaffMemberModelImplToJson(
        _$StaffMemberModelImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'business_id': instance.businessId,
      'created_at': instance.createdAt.toIso8601String(),
      'name': instance.name,
      'phone': instance.phone,
      'salary': instance.salary,
      'joining_date': instance.joiningDate.toIso8601String(),
      'is_active': instance.isActive,
    };
