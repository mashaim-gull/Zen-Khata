// ignore_for_file: invalid_annotation_target
library;

import 'package:freezed_annotation/freezed_annotation.dart';

import '../../domain/entities/salary_advance_entity.dart';

part 'salary_advance_model.freezed.dart';
part 'salary_advance_model.g.dart';

@freezed
class SalaryAdvanceModel with _$SalaryAdvanceModel {
  const factory SalaryAdvanceModel({
    required String id,
    required double amount,
    @JsonKey(name: 'created_at') required DateTime createdAt,
    @JsonKey(name: 'staff_id') required String staffId,
    @JsonKey(name: 'advance_date') required DateTime advanceDate,
  }) = _SalaryAdvanceModel;

  factory SalaryAdvanceModel.fromJson(Map<String, dynamic> json) =>
      _$SalaryAdvanceModelFromJson(json);

  const SalaryAdvanceModel._();

  SalaryAdvanceEntity toEntity() => SalaryAdvanceEntity(
        id: id,
        amount: amount,
        createdAt: createdAt,
        staffId: staffId,
        advanceDate: advanceDate,
      );
}
