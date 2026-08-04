library;

import 'package:freezed_annotation/freezed_annotation.dart';

part 'expense_entity.freezed.dart';

@freezed
class ExpenseEntity with _$ExpenseEntity {
  const factory ExpenseEntity({
    required String id,
    required String businessId,
    required String categoryId,
    required double amount,
    String? description,
    required DateTime createdAt,
    required bool isDeleted,
    required DateTime expenseDate,
  }) = _ExpenseEntity;
}
