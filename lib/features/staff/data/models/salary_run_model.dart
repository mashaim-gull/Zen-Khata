// ignore_for_file: invalid_annotation_target
library;

import 'package:freezed_annotation/freezed_annotation.dart';

import '../../domain/entities/salary_run_entity.dart';

part 'salary_run_model.freezed.dart';
part 'salary_run_model.g.dart';

@freezed
class SalaryRunModel with _$SalaryRunModel {
  const factory SalaryRunModel({
    required String id,
    @JsonKey(name: 'net_salary') required double netSalary,
    @JsonKey(name: 'created_at') required DateTime createdAt,
    @JsonKey(name: 'staff_id') required String staffId,
    required int month,
    required int year,
  }) = _SalaryRunModel;

  factory SalaryRunModel.fromJson(Map<String, dynamic> json) =>
      _$SalaryRunModelFromJson(json);

  const SalaryRunModel._();

  SalaryRunEntity toEntity() => SalaryRunEntity(
        id: id,
        netSalary: netSalary,
        createdAt: createdAt,
        staffId: staffId,
        month: month,
        year: year,
      );
}
