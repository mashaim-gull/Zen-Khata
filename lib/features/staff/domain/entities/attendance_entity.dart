library;

import 'package:freezed_annotation/freezed_annotation.dart';

part 'attendance_entity.freezed.dart';

@freezed
class AttendanceEntity with _$AttendanceEntity {
  const factory AttendanceEntity({
    required String id,
    required DateTime date,
    required String status, // 'present' | 'absent' | 'half_day' | 'paid_holiday'
    required String staffId,
    String? note,
  }) = _AttendanceEntity;
}
