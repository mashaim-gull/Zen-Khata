// ignore_for_file: invalid_annotation_target
library;

import 'package:freezed_annotation/freezed_annotation.dart';

import '../../domain/entities/expense_entity.dart';

part 'expense_model.freezed.dart';
part 'expense_model.g.dart';

@freezed
class ExpenseModel with _$ExpenseModel {
  const factory ExpenseModel({
    required String id,
    @JsonKey(name: 'business_id') required String businessId,
    @JsonKey(name: 'category_id') required String categoryId,
    required double amount,
    String? description,
    @JsonKey(name: 'created_at') required DateTime createdAt,
    @JsonKey(name: 'is_deleted') required bool isDeleted,
    @JsonKey(name: 'expense_date') required DateTime expenseDate,
  }) = _ExpenseModel;

  factory ExpenseModel.fromJson(Map<String, dynamic> json) =>
      _$ExpenseModelFromJson(json);

  const ExpenseModel._();

  ExpenseEntity toEntity() => ExpenseEntity(
        id: id,
        businessId: businessId,
        categoryId: categoryId,
        amount: amount,
        description: description,
        createdAt: createdAt,
        isDeleted: isDeleted,
        expenseDate: expenseDate,
      );
}
