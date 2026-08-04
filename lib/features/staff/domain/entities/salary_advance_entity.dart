library;

import 'package:freezed_annotation/freezed_annotation.dart';

part 'salary_advance_entity.freezed.dart';

@freezed
class SalaryAdvanceEntity with _$SalaryAdvanceEntity {
  const factory SalaryAdvanceEntity({
    required String id,
    required double amount,
    required DateTime createdAt,
    required String staffId,
    required DateTime advanceDate,
  }) = _SalaryAdvanceEntity;
}
