library;

import 'package:freezed_annotation/freezed_annotation.dart';

part 'staff_member_entity.freezed.dart';

@freezed
class StaffMemberEntity with _$StaffMemberEntity {
  const factory StaffMemberEntity({
    required String id,
    required String businessId,
    required DateTime createdAt,
    required String name,
    required String phone,
    required double salary,
    required DateTime joiningDate,
    required bool isActive,
  }) = _StaffMemberEntity;
}
