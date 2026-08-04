library;

import 'package:freezed_annotation/freezed_annotation.dart';

part 'cash_entry_entity.freezed.dart';

@freezed
class CashEntryEntity with _$CashEntryEntity {
  const factory CashEntryEntity({
    required String id,
    required String businessId,
    required String type, // 'income' | 'expense'
    required double amount,
    required String category,
    String? description,
    String? imagePath,
    required DateTime entryDate,
    required DateTime createdAt,
    required bool isDeleted,
  }) = _CashEntryEntity;
}
