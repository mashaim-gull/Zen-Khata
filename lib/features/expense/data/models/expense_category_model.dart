// ignore_for_file: invalid_annotation_target
library;

import 'package:freezed_annotation/freezed_annotation.dart';

import '../../domain/entities/expense_category_entity.dart';

part 'expense_category_model.freezed.dart';
part 'expense_category_model.g.dart';

@freezed
class ExpenseCategoryModel with _$ExpenseCategoryModel {
  const factory ExpenseCategoryModel({
    required String id,
    @JsonKey(name: 'business_id') required String businessId,
    required String name,
    @JsonKey(name: 'created_at') required DateTime createdAt,
  }) = _ExpenseCategoryModel;

  factory ExpenseCategoryModel.fromJson(Map<String, dynamic> json) =>
      _$ExpenseCategoryModelFromJson(json);

  const ExpenseCategoryModel._();

  ExpenseCategoryEntity toEntity() => ExpenseCategoryEntity(
        id: id,
        businessId: businessId,
        name: name,
        createdAt: createdAt,
      );
}
