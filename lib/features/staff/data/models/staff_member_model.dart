// ignore_for_file: invalid_annotation_target
library;

import 'package:freezed_annotation/freezed_annotation.dart';

import '../../domain/entities/staff_member_entity.dart';

part 'staff_member_model.freezed.dart';
part 'staff_member_model.g.dart';

@freezed
class StaffMemberModel with _$StaffMemberModel {
  const factory StaffMemberModel({
    required String id,
    @JsonKey(name: 'business_id') required String businessId,
    @JsonKey(name: 'created_at') required DateTime createdAt,
    required String name,
    required String phone,
    required double salary,
    @JsonKey(name: 'joining_date') required DateTime joiningDate,
    @JsonKey(name: 'is_active') required bool isActive,
  }) = _StaffMemberModel;

  factory StaffMemberModel.fromJson(Map<String, dynamic> json) =>
      _$StaffMemberModelFromJson(json);

  const StaffMemberModel._();

  StaffMemberEntity toEntity() => StaffMemberEntity(
        id: id,
        businessId: businessId,
        createdAt: createdAt,
        name: name,
        phone: phone,
        salary: salary,
        joiningDate: joiningDate,
        isActive: isActive,
      );
}
