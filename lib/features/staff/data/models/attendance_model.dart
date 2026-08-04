// ignore_for_file: invalid_annotation_target
library;

import 'package:freezed_annotation/freezed_annotation.dart';

import '../../domain/entities/attendance_entity.dart';

part 'attendance_model.freezed.dart';
part 'attendance_model.g.dart';

@freezed
class AttendanceModel with _$AttendanceModel {
  const factory AttendanceModel({
    required String id,
    required DateTime date,
    required String status,
    @JsonKey(name: 'staff_id') required String staffId,
    String? note,
  }) = _AttendanceModel;

  factory AttendanceModel.fromJson(Map<String, dynamic> json) =>
      _$AttendanceModelFromJson(json);

  const AttendanceModel._();

  AttendanceEntity toEntity() => AttendanceEntity(
        id: id,
        date: date,
        status: status,
        staffId: staffId,
        note: note,
      );
}
