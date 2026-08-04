library;

import 'package:freezed_annotation/freezed_annotation.dart';

part 'salary_run_entity.freezed.dart';

@freezed
class SalaryRunEntity with _$SalaryRunEntity {
  const factory SalaryRunEntity({
    required String id,
    required double netSalary,
    required DateTime createdAt,
    required String staffId,
    required int month, // 1 - 12
    required int year, // e.g. 2026
  }) = _SalaryRunEntity;
}
