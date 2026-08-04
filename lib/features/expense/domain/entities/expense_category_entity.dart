library;

import 'package:freezed_annotation/freezed_annotation.dart';

part 'expense_category_entity.freezed.dart';

@freezed
class ExpenseCategoryEntity with _$ExpenseCategoryEntity {
  const factory ExpenseCategoryEntity({
    required String id,
    required String businessId,
    required String name,
    required DateTime createdAt,
  }) = _ExpenseCategoryEntity;
}
